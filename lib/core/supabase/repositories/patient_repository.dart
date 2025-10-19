import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/patient_model.dart';

class PatientRepository {
  final SupabaseClient _client;
  final String _table = 'patients';

  PatientRepository(this._client);

  Future<List<PatientModel>> getAll() async {
    final response = await _client.from(_table).select();
    return response.map((json) => PatientModel.fromJson(json)).toList();
  }

  Future<PatientModel?> getById(String id) async {
    final response = await _client.from(_table).select().eq('id', id).single();
    return response != null ? PatientModel.fromJson(response) : null;
  }

  Future<PatientModel?> getByAuthId(String authId) async {
    final response = await _client.from(_table).select().eq('auth_id', authId).single();
    return response != null ? PatientModel.fromJson(response) : null;
  }

  Future<PatientModel> create(PatientModel patient) async {
    final response = await _client.from(_table).insert(patient.toJson()).select().single();
    return PatientModel.fromJson(response);
  }

  Future<PatientModel> update(PatientModel patient) async {
    final response = await _client
        .from(_table)
        .update(patient.toJson())
        .eq('id', patient.id)
        .select()
        .single();
    return PatientModel.fromJson(response);
  }

  Future<void> delete(String id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  Future<void> deleteByAuthId(String authId) async {
    await _client.from(_table).delete().eq('auth_id', authId);
  }

  Stream<List<PatientModel>> streamAll() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .map((events) => events.map((json) => PatientModel.fromJson(json)).toList());
  }

  Stream<PatientModel?> streamById(String id) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('id', id)
        .map((events) => events.isNotEmpty ? PatientModel.fromJson(events.first) : null);
  }

  Stream<PatientModel?> streamByAuthId(String authId) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('auth_id', authId)
        .map((events) => events.isNotEmpty ? PatientModel.fromJson(events.first) : null);
  }
} 