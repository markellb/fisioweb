import 'package:freezed_annotation/freezed_annotation.dart';


class Exercise {
  final int id;
  final String uuid;
  final String name;
  final String description;
  final int? category;
  final String categoryName;
  final List<int?> muscles;
  final List<String> muscleNames;
  final List<int?> musclesSecondary;
  final List<String> muscleSecondaryNames;
  final List<int?> equipment;
  final List<String> equipmentNames;
  final int? variations;
  final String licenseAuthor;
  final List<String> images;
  final List<Translation> translations;
  final List<Video> videos;
  final List<String> authorHistory;

  Exercise({
    required this.id,
    required this.uuid,
    required this.name,
    required this.description,
    this.category,
    this.categoryName = '',
    required this.muscles,
    this.muscleNames = const [],
    required this.musclesSecondary,
    this.muscleSecondaryNames = const [],
    required this.equipment,
    this.equipmentNames = const [],
    this.variations,
    this.licenseAuthor = '',
    this.images = const [],
    this.translations = const [],
    this.videos = const [],
    this.authorHistory = const [],
  });

  static String _getName(List<Translation> translations) {
    if (translations.isEmpty) {
      return 'Sin nombre';
    }
    
    // Intentar obtener el nombre en español primero
    try {
      final spanishTranslation = translations.firstWhere(
        (t) => t.language == 4, // 4 es el código para español
        orElse: () => translations.firstWhere(
          (t) => t.language == 2, // 2 es el código para inglés
          orElse: () => translations.first,
        ),
      );
      return spanishTranslation.name;
    } catch (e) {
      // Si hay algún error, devolver el primer nombre disponible
      return translations.first.name;
    }
  }

  static String _getDescription(List<Translation> translations) {
    if (translations.isEmpty) {
      return 'Sin descripción';
    }
    
    // Intentar obtener la descripción en español primero
    try {
      final spanishTranslation = translations.firstWhere(
        (t) => t.language == 4, // 4 es el código para español
        orElse: () => translations.firstWhere(
          (t) => t.language == 2, // 2 es el código para inglés
          orElse: () => translations.first,
        ),
      );
      return spanishTranslation.description;
    } catch (e) {
      // Si hay algún error, devolver la primera descripción disponible
      return translations.first.description;
    }
  }

  factory Exercise.fromJson(Map<String, dynamic> json) {
    final translations = (json['translations'] as List<dynamic>?)
        ?.map((t) => Translation.fromJson(t))
        .toList() ?? [];

    // Procesar imágenes
    final List<String> imageUrls = [];
    if (json['images'] != null) {
      if (json['images'] is List) {
        imageUrls.addAll((json['images'] as List).map((img) => img.toString()));
      } else if (json['images'] is String) {
        imageUrls.add(json['images'].toString());
      }
    }

    // Procesar videos
    final List<Video> videoList = [];
    if (json['videos'] != null && json['videos'] is List) {
      videoList.addAll(
        (json['videos'] as List).map((v) => Video.fromJson(v as Map<String, dynamic>))
      );
    }

    return Exercise(
      id: json['id'] as int,
      uuid: json['uuid'].toString(),
      name: _getName(translations),
      description: _getDescription(translations),
      category: json['category']?['id'] as int?,
      categoryName: json['category']?['name']?.toString() ?? '',
      muscles: (json['muscles'] as List<dynamic>?)?.map((m) => m['id'] as int).toList() ?? [],
      muscleNames: (json['muscles'] as List<dynamic>?)?.map((m) => m['name'] as String).toList() ?? [],
      musclesSecondary: (json['muscles_secondary'] as List<dynamic>?)?.map((m) => m['id'] as int).toList() ?? [],
      muscleSecondaryNames: (json['muscles_secondary'] as List<dynamic>?)?.map((m) => m['name'] as String).toList() ?? [],
      equipment: (json['equipment'] as List<dynamic>?)?.map((e) => e['id'] as int).toList() ?? [],
      equipmentNames: (json['equipment'] as List<dynamic>?)?.map((e) => e['name'] as String).toList() ?? [],
      variations: json['variations'] as int?,
      licenseAuthor: json['license_author']?.toString() ?? '',
      images: imageUrls,
      translations: translations,
      videos: videoList,
      authorHistory: (json['author_history'] as List<dynamic>?)?.cast<String>() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid,
      'name': name,
      'description': description,
      'category': category,
      'category_name': categoryName,
      'muscles': muscles,
      'muscle_names': muscleNames,
      'muscles_secondary': musclesSecondary,
      'muscle_secondary_names': muscleSecondaryNames,
      'equipment': equipment,
      'equipment_names': equipmentNames,
      'variations': variations,
      'license_author': licenseAuthor,
      'images': images,
      'translations': translations.map((t) => t.toJson()).toList(),
      'videos': videos.map((v) => v.toJson()).toList(),
      'author_history': authorHistory,
    };
  }
}

class Translation {
  final int id;
  final String uuid;
  final String name;
  final String description;
  final int exercise;
  final int language;
  final List<String> aliases;
  final List<String> notes;
  final int license;
  final String licenseTitle;
  final String licenseObjectUrl;
  final String licenseAuthor;
  final String licenseAuthorUrl;
  final String licenseDerivativeSourceUrl;
  final List<String> authorHistory;

  Translation({
    required this.id,
    required this.uuid,
    required this.name,
    required this.description,
    required this.exercise,
    required this.language,
    this.aliases = const [],
    this.notes = const [],
    required this.license,
    this.licenseTitle = '',
    this.licenseObjectUrl = '',
    this.licenseAuthor = '',
    this.licenseAuthorUrl = '',
    this.licenseDerivativeSourceUrl = '',
    this.authorHistory = const [],
  });

  factory Translation.fromJson(Map<String, dynamic> json) {
    return Translation(
      id: json['id'] as int,
      uuid: json['uuid'].toString(),
      name: json['name'].toString(),
      description: json['description']?.toString() ?? '',
      exercise: json['exercise'] as int,
      language: json['language'] as int,
      aliases: (json['aliases'] as List<dynamic>?)?.cast<String>() ?? [],
      notes: (json['notes'] as List<dynamic>?)?.cast<String>() ?? [],
      license: json['license'] as int,
      licenseTitle: json['license_title']?.toString() ?? '',
      licenseObjectUrl: json['license_object_url']?.toString() ?? '',
      licenseAuthor: json['license_author']?.toString() ?? '',
      licenseAuthorUrl: json['license_author_url']?.toString() ?? '',
      licenseDerivativeSourceUrl: json['license_derivative_source_url']?.toString() ?? '',
      authorHistory: (json['author_history'] as List<dynamic>?)?.cast<String>() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid,
      'name': name,
      'description': description,
      'exercise': exercise,
      'language': language,
      'aliases': aliases,
      'notes': notes,
      'license': license,
      'license_title': licenseTitle,
      'license_object_url': licenseObjectUrl,
      'license_author': licenseAuthor,
      'license_author_url': licenseAuthorUrl,
      'license_derivative_source_url': licenseDerivativeSourceUrl,
      'author_history': authorHistory,
    };
  }
}

class Video {
  final String uuid;
  final String url;
  final int size;
  final int duration;
  final int width;
  final int height;
  final String codec;
  final String codecLong;
  final String thumbnail;

  Video({
    required this.uuid,
    required this.url,
    required this.size,
    required this.duration,
    required this.width,
    required this.height,
    required this.codec,
    required this.codecLong,
    required this.thumbnail,
  });

  factory Video.fromJson(Map<String, dynamic> json) {
    return Video(
      uuid: json['uuid'].toString(),
      url: json['url'].toString(),
      size: json['size'] as int,
      duration: json['duration'] is int ? json['duration'] : (json['duration'] is String ? int.parse(json['duration']) : 0),
      width: json['width'] as int,
      height: json['height'] as int,
      codec: json['codec'].toString(),
      codecLong: json['codec_long'].toString(),
      thumbnail: json['thumbnail']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'url': url,
      'size': size,
      'duration': duration,
      'width': width,
      'height': height,
      'codec': codec,
      'codec_long': codecLong,
      'thumbnail': thumbnail,
    };
  }
} 