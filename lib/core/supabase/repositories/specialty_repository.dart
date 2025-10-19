import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/specialty_model.dart';

class SpecialtyRepository {
  final SupabaseClient _client;
  final String _table = 'specialties';

  SpecialtyRepository(this._client);

  Future<List<SpecialtyModel>> getAll() async {
    final response = await _client.from(_table).select();
    return response.map((json) => SpecialtyModel.fromJson(json)).toList();
  }

  Future<SpecialtyModel?> getById(String id) async {
    final response = await _client.from(_table).select().eq('id', id).single();
    return response != null ? SpecialtyModel.fromJson(response) : null;
  }

  Future<SpecialtyModel?> getByName(String name) async {
    final response = await _client.from(_table).select().eq('name', name).single();
    return response != null ? SpecialtyModel.fromJson(response) : null;
  }

  Future<SpecialtyModel> create(SpecialtyModel specialty) async {
    final response = await _client.from(_table).insert(specialty.toJson()).select().single();
    return SpecialtyModel.fromJson(response);
  }

  Future<SpecialtyModel> update(SpecialtyModel specialty) async {
    final response = await _client
        .from(_table)
        .update(specialty.toJson())
        .eq('id', specialty.id)
        .select()
        .single();
    return SpecialtyModel.fromJson(response);
  }

  Future<void> delete(String id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  Stream<List<SpecialtyModel>> streamAll() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .map((events) => events.map((json) => SpecialtyModel.fromJson(json)).toList());
  }

  Stream<SpecialtyModel?> streamById(String id) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('id', id)
        .map((events) => events.isNotEmpty ? SpecialtyModel.fromJson(events.first) : null);
  }
} 