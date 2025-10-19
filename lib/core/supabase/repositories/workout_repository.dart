import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/workout_model.dart';

class WorkoutRepository {
  final SupabaseClient _client;
  final String _table = 'workouts.workout';

  WorkoutRepository(this._client);

  Future<List<WorkoutModel>> getAll() async {
    final response = await _client.from(_table).select();
    return response.map((json) => WorkoutModel.fromJson(json)).toList();
  }

  Future<WorkoutModel?> getById(int id) async {
    final response = await _client.from(_table).select().eq('id', id).single();
    return response != null ? WorkoutModel.fromJson(response) : null;
  }

  Future<List<WorkoutModel>> getByName(String name) async {
    final response = await _client.from(_table).select().ilike('name', '%$name%');
    return response.map((json) => WorkoutModel.fromJson(json)).toList();
  }

  Future<WorkoutModel> create(WorkoutModel workout) async {
    final response = await _client.from(_table).insert(workout.toJson()).select().single();
    return WorkoutModel.fromJson(response);
  }

  Future<WorkoutModel> update(WorkoutModel workout) async {
    final response = await _client
        .from(_table)
        .update(workout.toJson())
        .eq('id', workout.id)
        .select()
        .single();
    return WorkoutModel.fromJson(response);
  }

  Future<void> delete(int id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  Stream<List<WorkoutModel>> streamAll() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .map((events) => events.map((json) => WorkoutModel.fromJson(json)).toList());
  }

  Stream<WorkoutModel?> streamById(int id) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('id', id)
        .map((events) => events.isNotEmpty ? WorkoutModel.fromJson(events.first) : null);
  }
} 