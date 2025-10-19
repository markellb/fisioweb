import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/therapist_specialty_model.dart';

class TherapistSpecialtyRepository {
  final SupabaseClient _client;
  final String _table = 'therapist_specialties';

  TherapistSpecialtyRepository(this._client);

  Future<List<TherapistSpecialtyModel>> getAll() async {
    final response = await _client.from(_table).select();
    return response.map((json) => TherapistSpecialtyModel.fromJson(json)).toList();
  }

  Future<TherapistSpecialtyModel?> getByTherapistAndSpecialty(String therapistId, String specialtyId) async {
    final response = await _client
        .from(_table)
        .select()
        .eq('therapist_id', therapistId)
        .eq('specialty_id', specialtyId)
        .single();
    return response != null ? TherapistSpecialtyModel.fromJson(response) : null;
  }

  Future<List<TherapistSpecialtyModel>> getByTherapistId(String therapistId) async {
    final response = await _client.from(_table).select().eq('therapist_id', therapistId);
    return response.map((json) => TherapistSpecialtyModel.fromJson(json)).toList();
  }

  Future<List<TherapistSpecialtyModel>> getBySpecialtyId(String specialtyId) async {
    final response = await _client.from(_table).select().eq('specialty_id', specialtyId);
    return response.map((json) => TherapistSpecialtyModel.fromJson(json)).toList();
  }

  Future<TherapistSpecialtyModel> create(TherapistSpecialtyModel therapistSpecialty) async {
    final response = await _client.from(_table).insert(therapistSpecialty.toJson()).select().single();
    return TherapistSpecialtyModel.fromJson(response);
  }

  Future<TherapistSpecialtyModel> update(TherapistSpecialtyModel therapistSpecialty) async {
    final response = await _client
        .from(_table)
        .update(therapistSpecialty.toJson())
        .eq('therapist_id', therapistSpecialty.therapistId)
        .eq('specialty_id', therapistSpecialty.specialtyId)
        .select()
        .single();
    return TherapistSpecialtyModel.fromJson(response);
  }

  Future<void> delete(String therapistId, String specialtyId) async {
    await _client
        .from(_table)
        .delete()
        .eq('therapist_id', therapistId)
        .eq('specialty_id', specialtyId);
  }

  Future<void> deleteByTherapistId(String therapistId) async {
    await _client.from(_table).delete().eq('therapist_id', therapistId);
  }

  Future<void> deleteBySpecialtyId(String specialtyId) async {
    await _client.from(_table).delete().eq('specialty_id', specialtyId);
  }

  Stream<List<TherapistSpecialtyModel>> streamAll() {
    return _client
        .from(_table)
        .stream(primaryKey: ['therapist_id', 'specialty_id'])
        .map((events) => events.map((json) => TherapistSpecialtyModel.fromJson(json)).toList());
  }

  Stream<List<TherapistSpecialtyModel>> streamByTherapistId(String therapistId) {
    return _client
        .from(_table)
        .stream(primaryKey: ['therapist_id', 'specialty_id'])
        .eq('therapist_id', therapistId)
        .map((events) => events.map((json) => TherapistSpecialtyModel.fromJson(json)).toList());
  }

  Stream<List<TherapistSpecialtyModel>> streamBySpecialtyId(String specialtyId) {
    return _client
        .from(_table)
        .stream(primaryKey: ['therapist_id', 'specialty_id'])
        .eq('specialty_id', specialtyId)
        .map((events) => events.map((json) => TherapistSpecialtyModel.fromJson(json)).toList());
  }
} 