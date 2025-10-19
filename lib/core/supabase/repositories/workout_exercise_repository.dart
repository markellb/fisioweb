import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/workout_exercise_model.dart';

class WorkoutExerciseRepository {
  final SupabaseClient _client;
  final String _table = 'workouts.workout_exercise';

  WorkoutExerciseRepository(this._client);

  Future<List<WorkoutExerciseModel>> getAll() async {
    final response = await _client.from(_table).select();
    return response.map((json) => WorkoutExerciseModel.fromJson(json)).toList();
  }

  Future<WorkoutExerciseModel?> getById(int id) async {
    final response = await _client.from(_table).select().eq('id', id).single();
    return response != null ? WorkoutExerciseModel.fromJson(response) : null;
  }

  Future<List<WorkoutExerciseModel>> getByWorkoutId(int workoutId) async {
    final response = await _client.from(_table).select().eq('workout_id', workoutId).order('workout_order');
    return response.map((json) => WorkoutExerciseModel.fromJson(json)).toList();
  }

  Future<List<WorkoutExerciseModel>> getByExerciseId(int exerciseId) async {
    final response = await _client.from(_table).select().eq('exercise_id', exerciseId);
    return response.map((json) => WorkoutExerciseModel.fromJson(json)).toList();
  }

  Future<WorkoutExerciseModel> create(WorkoutExerciseModel workoutExercise) async {
    final response = await _client.from(_table).insert(workoutExercise.toJson()).select().single();
    return WorkoutExerciseModel.fromJson(response);
  }

  Future<WorkoutExerciseModel> update(WorkoutExerciseModel workoutExercise) async {
    final response = await _client
        .from(_table)
        .update(workoutExercise.toJson())
        .eq('id', workoutExercise.id)
        .select()
        .single();
    return WorkoutExerciseModel.fromJson(response);
  }

  Future<void> delete(int id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  Future<void> deleteByWorkoutId(int workoutId) async {
    await _client.from(_table).delete().eq('workout_id', workoutId);
  }

  Future<void> deleteByExerciseId(int exerciseId) async {
    await _client.from(_table).delete().eq('exercise_id', exerciseId);
  }

  Stream<List<WorkoutExerciseModel>> streamAll() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .map((events) => events.map((json) => WorkoutExerciseModel.fromJson(json)).toList());
  }

  Stream<WorkoutExerciseModel?> streamById(int id) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('id', id)
        .map((events) => events.isNotEmpty ? WorkoutExerciseModel.fromJson(events.first) : null);
  }

  Stream<List<WorkoutExerciseModel>> streamByWorkoutId(int workoutId) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('workout_id', workoutId)
        .order('workout_order')
        .map((events) => events.map((json) => WorkoutExerciseModel.fromJson(json)).toList());
  }
} 