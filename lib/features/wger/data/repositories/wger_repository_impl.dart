import '../../domain/repositories/wger_repository.dart';
import '../datasources/wger_api_client.dart';
import '../models/exercise_model.dart';
import '../models/muscle_model.dart';
import 'package:dio/dio.dart';

class WgerRepositoryImpl implements WgerRepository {
  final WgerApiClient _apiClient;

  WgerRepositoryImpl({WgerApiClient? apiClient})
      : _apiClient = apiClient ?? WgerApiClient(dio: Dio());

  @override
  Future<List<Exercise>> getExercises() async {
    try {
      return await _apiClient.getExercises();
    } catch (e) {
      throw Exception('Failed to load exercises: $e');
    }
  }

  @override
  Future<List<Muscle>> getMuscles() async {
    try {
      return await _apiClient.getMuscles();
    } catch (e) {
      throw Exception('Failed to load muscles: $e');
    }
  }

  @override
  Future<Exercise> getExercise(int id) async {
    try {
      return await _apiClient.getExercise(id);
    } catch (e) {
      throw Exception('Failed to load exercise: $e');
    }
  }

  @override
  Future<List<Exercise>> searchExercisesByName(String query) async {
    try {
      return await _apiClient.searchExercisesByName(query);
    } catch (e) {
      throw Exception('Failed to search exercises: $e');
    }
  }

  @override
  Future<List<Exercise>> getExercisesByPrimaryMuscle(int muscleId) async {
    try {
      return await _apiClient.getExercisesByPrimaryMuscle(muscleId);
    } catch (e) {
      throw Exception('Failed to load exercises by primary muscle: $e');
    }
  }

  @override
  Future<List<Exercise>> getExercisesBySecondaryMuscle(int muscleId) async {
    try {
      return await _apiClient.getExercisesBySecondaryMuscle(muscleId);
    } catch (e) {
      throw Exception('Failed to load exercises by secondary muscle: $e');
    }
  }

  @override
  Future<Map<int, String>> getCategories() async {
    try {
      return await _apiClient.getCategories();
    } catch (e) {
      throw Exception('Failed to load categories: $e');
    }
  }

  @override
  Future<Map<int, String>> getEquipment() async {
    try {
      return await _apiClient.getEquipment();
    } catch (e) {
      throw Exception('Failed to load equipment: $e');
    }
  }

  void dispose() {
    _apiClient.dispose();
  }
} 