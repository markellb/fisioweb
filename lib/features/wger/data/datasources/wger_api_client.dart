import 'package:dio/dio.dart';
import '../models/exercise_model.dart';
import '../models/muscle_model.dart';

class WgerApiClient {
  final Dio _dio;
  final String _baseUrl;

  WgerApiClient({
    required Dio dio,
    String baseUrl = 'https://wger.de/api/v2',
  })  : _dio = dio,
        _baseUrl = baseUrl;

  Future<Response> get(String path) async {
    try {
      final response = await _dio.get('$_baseUrl$path');
      return response;
    } catch (e) {
      throw Exception('Failed to make GET request: $e');
    }
  }

  Future<List<Map<String, dynamic>>> getExerciseImages(int exerciseId) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/exerciseimage/',
        queryParameters: {'exercise': exerciseId},
      );
      if (response.statusCode == 200) {
        final List<dynamic> results = response.data['results'];
        return results.cast<Map<String, dynamic>>();
      } else {
        throw Exception('Failed to load exercise images: ${response.statusCode}');
      }
    } catch (e) {
      print('Error loading exercise images: $e');
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> getExerciseVideos(int exerciseId) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/video/',
        queryParameters: {'exercise': exerciseId},
      );
      if (response.statusCode == 200) {
        final List<dynamic> results = response.data['results'];
        return results.cast<Map<String, dynamic>>();
      } else {
        throw Exception('Failed to load exercise videos: ${response.statusCode}');
      }
    } catch (e) {
      print('Error loading exercise videos: $e');
      return [];
    }
  }

  Future<List<Exercise>> getExercises() async {
    try {
      print('Fetching exercises...');
      List<Exercise> allExercises = [];
      String? nextUrl = '$_baseUrl/exerciseinfo/';
      int pageCount = 0;
      const maxPages = 50; // Límite de seguridad para evitar bucles infinitos

      while (nextUrl != null && pageCount < maxPages) {
        pageCount++;
        print('Fetching page $pageCount...');
        
        final response = await _dio.get(nextUrl);
        if (response.statusCode != 200) {
          throw Exception('Failed to load exercises: ${response.statusCode}');
        }

        final data = response.data;
        if (data is! Map<String, dynamic> || !data.containsKey('results')) {
          throw Exception('Invalid response format: missing results key');
        }

        final results = data['results'] as List;
        print('Found ${results.length} exercises in page $pageCount');

        // Obtener categorías y equipamiento
        final categories = await getCategories();
        final equipment = await getEquipment();
        final muscles = await getMuscles();
        final muscleMap = {for (var m in muscles) m.id: m.name};

        final exercises = await Future.wait(results.map((json) async {
          try {
            // Añadir nombres de categoría y equipamiento
            final categoryId = json['category'] is Map ? json['category']['id'] as int : json['category'] as int;
            final equipmentIds = (json['equipment'] as List?)?.map((e) => e is Map ? e['id'] as int : e as int).toList() ?? [];
            final muscleIds = (json['muscles'] as List?)?.map((m) => m is Map ? m['id'] as int : m as int).toList() ?? [];
            final muscleSecondaryIds = (json['muscles_secondary'] as List?)?.map((m) => m is Map ? m['id'] as int : m as int).toList() ?? [];

            json['category_name'] = categories[categoryId] ?? '';
            json['equipment_names'] = equipmentIds.map((id) => equipment[id] ?? '').toList();
            json['muscle_names'] = muscleIds.map((id) => muscleMap[id] ?? '').toList();
            json['muscle_secondary_names'] = muscleSecondaryIds.map((id) => muscleMap[id] ?? '').toList();

            // Obtener imágenes y videos
            final images = await getExerciseImages(json['id'] as int);
            final videos = await getExerciseVideos(json['id'] as int);

            // Procesar imágenes
            json['images'] = images.map((img) {
              final imageUrl = img['image'] as String;
              if (imageUrl.startsWith('http')) {
                return imageUrl;
              }
              final cleanUrl = imageUrl.replaceAll('/api/v2/exerciseimage/', '');
              return 'https://wger.de$cleanUrl';
            }).toList();

            // Procesar videos
            json['videos'] = videos.map((vid) => {
              'uuid': vid['uuid'],
              'url': vid['video'].toString().startsWith('http') 
                ? vid['video'] 
                : 'https://wger.de${vid['video'].toString().replaceAll('/api/v2/video/', '')}',
              'size': vid['size'],
              'duration': (double.parse(vid['duration'].toString()) * 1000).round(),
              'width': vid['width'],
              'height': vid['height'],
              'codec': vid['codec'],
              'codec_long': vid['codec_long'],
              'thumbnail': vid['thumbnail'] != null 
                ? (vid['thumbnail'].toString().startsWith('http') 
                  ? vid['thumbnail'] 
                  : 'https://wger.de${vid['thumbnail'].toString().replaceAll('/api/v2/video/', '')}')
                : '',
            }).toList();

            return Exercise.fromJson(json);
          } catch (e) {
            print('Error processing exercise ${json['id']}: $e');
            rethrow;
          }
        }));

        allExercises.addAll(exercises);
        
        // Get next page URL
        nextUrl = data['next'] as String?;
        if (nextUrl != null) {
          print('Next page URL: $nextUrl');
        }
      }

      print('Total exercises found: ${allExercises.length}');
      return allExercises;
    } catch (e) {
      print('Error fetching exercises: $e');
      rethrow;
    }
  }

  Future<Exercise> getExercise(int id) async {
    try {
      print('Fetching exercise $id from $_baseUrl/exerciseinfo/$id/');
      final response = await _dio.get('$_baseUrl/exerciseinfo/$id/');
      //print('Response status: ${response.statusCode}');
      //print('Response data: ${response.data}');
      
      if (response.statusCode != 200) {
        throw Exception('Failed to load exercise: ${response.statusCode}');
      }

      final json = response.data;
      
      // Obtener imágenes y videos
      final images = await getExerciseImages(id);
      final videos = await getExerciseVideos(id);

      // Procesar imágenes
      json['images'] = images.map((img) {
        final imageUrl = img['image'] as String;
        // Si la URL ya es completa, la usamos tal cual
        if (imageUrl.startsWith('http')) {
          return imageUrl;
        }
        // Si es una ruta relativa, la concatenamos con la URL base
        // Removemos cualquier prefijo de API que pueda estar presente
        final cleanUrl = imageUrl.replaceAll('/api/v2/exerciseimage/', '');
        return 'https://wger.de$cleanUrl';
      }).toList();

      // Procesar videos
      json['videos'] = videos.map((vid) => {
        'uuid': vid['uuid'],
        'url': vid['video'].toString().startsWith('http') 
          ? vid['video'] 
          : 'https://wger.de${vid['video'].toString().replaceAll('/api/v2/video/', '')}',
        'size': vid['size'],
        'duration': (double.parse(vid['duration'].toString()) * 1000).round(), // Convertir a milisegundos
        'width': vid['width'],
        'height': vid['height'],
        'codec': vid['codec'],
        'codec_long': vid['codec_long'],
        'thumbnail': vid['thumbnail'] != null 
          ? (vid['thumbnail'].toString().startsWith('http') 
            ? vid['thumbnail'] 
            : 'https://wger.de${vid['thumbnail'].toString().replaceAll('/api/v2/video/', '')}')
          : '',
      }).toList();

      return Exercise.fromJson(json);
    } catch (e) {
      print('Error in getExercise: $e');
      rethrow;
    }
  }

  Future<List<Muscle>> getMuscles() async {
    try {
      print('Fetching muscles...');
      final response = await _dio.get('$_baseUrl/muscle/');
      //print('Response status: ${response.statusCode}');
      //print('Response data: ${response.data}');

      if (response.statusCode == 200) {
        final data = response.data;
        if (data is! Map<String, dynamic> || !data.containsKey('results')) {
          throw Exception('Invalid response format: missing results key');
        }

        final results = data['results'] as List;
        print('Found ${results.length} muscles');
        return results.map((json) => Muscle.fromJson(json)).toList();
      }
      throw Exception('Failed to load muscles');
    } catch (e) {
      print('Error fetching muscles: $e');
      rethrow;
    }
  }

  Future<Map<int, String>> getCategories() async {
    try {
      final response = await _dio.get('$_baseUrl/exercisecategory/');
      if (response.statusCode == 200) {
        final List<dynamic> results = response.data['results'];
        return {
          for (var category in results)
            category['id'] as int: category['name'] as String
        };
      } else {
        throw Exception('Failed to load categories: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load categories: $e');
    }
  }

  Future<Map<int, String>> getEquipment() async {
    try {
      final response = await _dio.get('$_baseUrl/equipment/');
      if (response.statusCode == 200) {
        final List<dynamic> results = response.data['results'];
        return {
          for (var equipment in results)
            equipment['id'] as int: equipment['name'] as String
        };
      } else {
        throw Exception('Failed to load equipment: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load equipment: $e');
    }
  }

  Future<List<Exercise>> searchExercisesByName(String query) async {
    try {
      print('Searching exercises with query: $query');
      final response = await _dio.get(
        '$_baseUrl/exerciseinfo/',
        queryParameters: {'search': query},
      );
      //print('Response status: ${response.statusCode}');
      //print('Response data: ${response.data}');
      
      if (response.statusCode != 200) {
        throw Exception('Failed to search exercises: ${response.statusCode}');
      }

      final data = response.data;
      if (data == null || !data.containsKey('results')) {
        throw Exception('Invalid response format: missing results');
      }

      final results = data['results'] as List;
      print('Number of exercises found: ${results.length}');
      
      return results.map((json) => Exercise.fromJson(Map<String, dynamic>.from(json))).toList();
    } catch (e) {
      print('Error in searchExercisesByName: $e');
      rethrow;
    }
  }

  Future<List<Exercise>> getExercisesByPrimaryMuscle(int muscleId) async {
    try {
      print('Fetching exercises for primary muscle: $muscleId');
      final response = await _dio.get(
        '$_baseUrl/exerciseinfo/',
        queryParameters: {'muscles': muscleId},
      );
      //print('Response status: ${response.statusCode}');
      //print('Response data: ${response.data}');
      
      if (response.statusCode != 200) {
        throw Exception('Failed to load exercises by muscle: ${response.statusCode}');
      }

      final data = response.data;
      if (data == null || !data.containsKey('results')) {
        throw Exception('Invalid response format: missing results');
      }

      final results = data['results'] as List;
      print('Number of exercises found: ${results.length}');
      
      return results.map((json) => Exercise.fromJson(Map<String, dynamic>.from(json))).toList();
    } catch (e) {
      print('Error in getExercisesByPrimaryMuscle: $e');
      rethrow;
    }
  }

  Future<List<Exercise>> getExercisesBySecondaryMuscle(int muscleId) async {
    try {
      print('Fetching exercises for secondary muscle: $muscleId');
      final response = await _dio.get(
        '$_baseUrl/exerciseinfo/',
        queryParameters: {'muscles_secondary': muscleId},
      );
      //print('Response status: ${response.statusCode}');
      //print('Response data: ${response.data}');
      
      if (response.statusCode != 200) {
        throw Exception('Failed to load exercises by secondary muscle: ${response.statusCode}');
      }

      final data = response.data;
      if (data == null || !data.containsKey('results')) {
        throw Exception('Invalid response format: missing results');
      }

      final results = data['results'] as List;
      print('Number of exercises found: ${results.length}');
      
      return results.map((json) => Exercise.fromJson(Map<String, dynamic>.from(json))).toList();
    } catch (e) {
      print('Error in getExercisesBySecondaryMuscle: $e');
      rethrow;
    }
  }

  void dispose() {
    _dio.close();
  }
} 