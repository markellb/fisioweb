import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/therapist_model.dart';

class TherapistRepository {
  final SupabaseClient _client;
  final String _table = 'therapists';

  TherapistRepository(this._client);

  Future<List<TherapistModel>> getAll() async {
    final response = await _client.from(_table).select();
    return response.map((json) => TherapistModel.fromJson(json)).toList();
  }

  Future<TherapistModel?> getById(String id) async {
    final response = await _client.from(_table).select().eq('id', id).single();
    return response != null ? TherapistModel.fromJson(response) : null;
  }

  Future<TherapistModel?> getByAuthId(String authId) async {
    final response = await _client.from(_table).select().eq('auth_id', authId).single();
    return response != null ? TherapistModel.fromJson(response) : null;
  }

  Future<TherapistModel> create(TherapistModel therapist) async {
    final response = await _client.from(_table).insert(therapist.toJson()).select().single();
    return TherapistModel.fromJson(response);
  }

  Future<TherapistModel> update(TherapistModel therapist) async {
    final response = await _client
        .from(_table)
        .update(therapist.toJson())
        .eq('id', therapist.id)
        .select()
        .single();
    return TherapistModel.fromJson(response);
  }

  Future<void> delete(String id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  Future<void> deleteByAuthId(String authId) async {
    await _client.from(_table).delete().eq('auth_id', authId);
  }

  Stream<List<TherapistModel>> streamAll() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .map((events) => events.map((json) => TherapistModel.fromJson(json)).toList());
  }

  Stream<TherapistModel?> streamById(String id) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('id', id)
        .map((events) => events.isNotEmpty ? TherapistModel.fromJson(events.first) : null);
  }

  Stream<TherapistModel?> streamByAuthId(String authId) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('auth_id', authId)
        .map((events) => events.isNotEmpty ? TherapistModel.fromJson(events.first) : null);
  }

} 