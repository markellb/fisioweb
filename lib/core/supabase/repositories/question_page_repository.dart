import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/question_page_model.dart';

class QuestionPageRepository {
  final SupabaseClient _client;
  final String _table = 'question_pages';

  QuestionPageRepository(this._client);

  Future<List<QuestionPageModel>> getAll() async {
    final response = await _client.from(_table).select();
    return response.map((json) => QuestionPageModel.fromJson(json)).toList();
  }

  Future<QuestionPageModel?> getById(String id) async {
    final response = await _client.from(_table).select().eq('id', id).single();
    return response != null ? QuestionPageModel.fromJson(response) : null;
  }

  Future<List<QuestionPageModel>> getByTherapistId(String therapistId) async {
    final response = await _client.from(_table).select().eq('therapist_id', therapistId);
    return response.map((json) => QuestionPageModel.fromJson(json)).toList();
  }

  Future<List<QuestionPageModel>> getByTherapistAndSpecialty(String therapistId, String specialtyId) async {
    final response = await _client
        .from(_table)
        .select()
        .eq('therapist_id', therapistId)
        .eq('specialty_id', specialtyId);
    return response.map((json) => QuestionPageModel.fromJson(json)).toList();
  }

  Future<QuestionPageModel> create(QuestionPageModel questionPage) async {
    final response = await _client.from(_table).insert(questionPage.toJson()).select().single();
    return QuestionPageModel.fromJson(response);
  }

  Future<QuestionPageModel> update(QuestionPageModel questionPage) async {
    final response = await _client
        .from(_table)
        .update(questionPage.toJson())
        .eq('id', questionPage.id)
        .select()
        .single();
    return QuestionPageModel.fromJson(response);
  }

  Future<void> delete(String id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  Future<void> deleteByTherapistId(String therapistId) async {
    await _client.from(_table).delete().eq('therapist_id', therapistId);
  }

  Stream<List<QuestionPageModel>> streamAll() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .map((events) => events.map((json) => QuestionPageModel.fromJson(json)).toList());
  }

  Stream<QuestionPageModel?> streamById(String id) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('id', id)
        .map((events) => events.isNotEmpty ? QuestionPageModel.fromJson(events.first) : null);
  }

  Stream<List<QuestionPageModel>> streamByTherapistId(String therapistId) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('therapist_id', therapistId)
        .map((events) => events.map((json) => QuestionPageModel.fromJson(json)).toList());
  }
} 