import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/assigned_workout_model.dart';

class AssignedWorkoutRepository {
  final SupabaseClient _client;
  final String _table = 'workouts.assisgned_workout';

  AssignedWorkoutRepository(this._client);

  Future<List<AssignedWorkoutModel>> getAll() async {
    final response = await _client.from(_table).select();
    return response.map((json) => AssignedWorkoutModel.fromJson(json)).toList();
  }

  Future<AssignedWorkoutModel?> getById(int id) async {
    final response = await _client.from(_table).select().eq('id', id).single();
    return response != null ? AssignedWorkoutModel.fromJson(response) : null;
  }

  Future<List<AssignedWorkoutModel>> getByTherapistId(String therapistId) async {
    final response = await _client.from(_table).select().eq('therapist_id', therapistId);
    return response.map((json) => AssignedWorkoutModel.fromJson(json)).toList();
  }

  Future<List<AssignedWorkoutModel>> getByPatientId(String patientId) async {
    final response = await _client.from(_table).select().eq('patient_id', patientId);
    return response.map((json) => AssignedWorkoutModel.fromJson(json)).toList();
  }

  Future<List<AssignedWorkoutModel>> getByWorkoutId(int workoutId) async {
    final response = await _client.from(_table).select().eq('workout_id', workoutId);
    return response.map((json) => AssignedWorkoutModel.fromJson(json)).toList();
  }

  Future<List<AssignedWorkoutModel>> getByTherapistAndPatient(String therapistId, String patientId) async {
    final response = await _client
        .from(_table)
        .select()
        .eq('therapist_id', therapistId)
        .eq('patient_id', patientId);
    return response.map((json) => AssignedWorkoutModel.fromJson(json)).toList();
  }

  Future<AssignedWorkoutModel> create(AssignedWorkoutModel assignedWorkout) async {
    final response = await _client.from(_table).insert(assignedWorkout.toJson()).select().single();
    return AssignedWorkoutModel.fromJson(response);
  }

  Future<AssignedWorkoutModel> update(AssignedWorkoutModel assignedWorkout) async {
    final response = await _client
        .from(_table)
        .update(assignedWorkout.toJson())
        .eq('id', assignedWorkout.id)
        .select()
        .single();
    return AssignedWorkoutModel.fromJson(response);
  }

  Future<void> delete(int id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  Future<void> deleteByTherapistId(String therapistId) async {
    await _client.from(_table).delete().eq('therapist_id', therapistId);
  }

  Future<void> deleteByPatientId(String patientId) async {
    await _client.from(_table).delete().eq('patient_id', patientId);
  }

  Future<void> deleteByWorkoutId(int workoutId) async {
    await _client.from(_table).delete().eq('workout_id', workoutId);
  }

  Stream<List<AssignedWorkoutModel>> streamAll() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .map((events) => events.map((json) => AssignedWorkoutModel.fromJson(json)).toList());
  }

  Stream<AssignedWorkoutModel?> streamById(int id) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('id', id)
        .map((events) => events.isNotEmpty ? AssignedWorkoutModel.fromJson(events.first) : null);
  }

  Stream<List<AssignedWorkoutModel>> streamByTherapistId(String therapistId) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('therapist_id', therapistId)
        .map((events) => events.map((json) => AssignedWorkoutModel.fromJson(json)).toList());
  }

  Stream<List<AssignedWorkoutModel>> streamByPatientId(String patientId) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('patient_id', patientId)
        .map((events) => events.map((json) => AssignedWorkoutModel.fromJson(json)).toList());
  }
} 