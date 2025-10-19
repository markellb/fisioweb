import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/exercise_model.dart';

class ExerciseRepository {
  final SupabaseClient _client;
  final String _table = 'workouts.exercise';

  ExerciseRepository(this._client);

  Future<List<ExerciseModel>> getAll() async {
    final response = await _client.from(_table).select();
    return response.map((json) => ExerciseModel.fromJson(json)).toList();
  }

  Future<ExerciseModel?> getById(int id) async {
    final response = await _client.from(_table).select().eq('id', id).single();
    return response != null ? ExerciseModel.fromJson(response) : null;
  }

  Future<ExerciseModel?> getByWgerId(String wgerId) async {
    final response = await _client.from(_table).select().eq('wger_id', wgerId).single();
    return response != null ? ExerciseModel.fromJson(response) : null;
  }

  Future<List<ExerciseModel>> getByCategory(String category) async {
    final response = await _client.from(_table).select().contains('categories', [category]);
    return response.map((json) => ExerciseModel.fromJson(json)).toList();
  }

  Future<List<ExerciseModel>> getByEquipment(String equipment) async {
    final response = await _client.from(_table).select().contains('equipment', [equipment]);
    return response.map((json) => ExerciseModel.fromJson(json)).toList();
  }

  Future<List<ExerciseModel>> getByMuscle(String muscle) async {
    final response = await _client
        .from(_table)
        .select()
        .or('primary_muscle.cs.{${muscle}},secondary_muscle.cs.{${muscle}}');
    return response.map((json) => ExerciseModel.fromJson(json)).toList();
  }

  Future<ExerciseModel> create(ExerciseModel exercise) async {
    final response = await _client.from(_table).insert(exercise.toJson()).select().single();
    return ExerciseModel.fromJson(response);
  }

  Future<ExerciseModel> update(ExerciseModel exercise) async {
    final response = await _client
        .from(_table)
        .update(exercise.toJson())
        .eq('id', exercise.id)
        .select()
        .single();
    return ExerciseModel.fromJson(response);
  }

  Future<void> delete(int id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  Stream<List<ExerciseModel>> streamAll() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .map((events) => events.map((json) => ExerciseModel.fromJson(json)).toList());
  }

  Stream<ExerciseModel?> streamById(int id) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('id', id)
        .map((events) => events.isNotEmpty ? ExerciseModel.fromJson(events.first) : null);
  }
} 