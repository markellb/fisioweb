import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/question_option_model.dart';

class QuestionOptionRepository {
  final SupabaseClient _client;
  final String _table = 'question_options';

  QuestionOptionRepository(this._client);

  Future<List<QuestionOptionModel>> getAll() async {
    final response = await _client.from(_table).select();
    return response.map((json) => QuestionOptionModel.fromJson(json)).toList();
  }

  Future<QuestionOptionModel?> getById(String id) async {
    final response = await _client.from(_table).select().eq('id', id).single();
    return response != null ? QuestionOptionModel.fromJson(response) : null;
  }

  Future<List<QuestionOptionModel>> getByQuestionPageId(String questionPageId) async {
    final response = await _client.from(_table).select().eq('question_page_id', questionPageId);
    return response.map((json) => QuestionOptionModel.fromJson(json)).toList();
  }

  Future<QuestionOptionModel> create(QuestionOptionModel questionOption) async {
    final response = await _client.from(_table).insert(questionOption.toJson()).select().single();
    return QuestionOptionModel.fromJson(response);
  }

  Future<QuestionOptionModel> update(QuestionOptionModel questionOption) async {
    final response = await _client
        .from(_table)
        .update(questionOption.toJson())
        .eq('id', questionOption.id)
        .select()
        .single();
    return QuestionOptionModel.fromJson(response);
  }

  Future<void> delete(String id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  Future<void> deleteByQuestionPageId(String questionPageId) async {
    await _client.from(_table).delete().eq('question_page_id', questionPageId);
  }

  Stream<List<QuestionOptionModel>> streamAll() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .map((events) => events.map((json) => QuestionOptionModel.fromJson(json)).toList());
  }

  Stream<QuestionOptionModel?> streamById(String id) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('id', id)
        .map((events) => events.isNotEmpty ? QuestionOptionModel.fromJson(events.first) : null);
  }

  Stream<List<QuestionOptionModel>> streamByQuestionPageId(String questionPageId) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('question_page_id', questionPageId)
        .map((events) => events.map((json) => QuestionOptionModel.fromJson(json)).toList());
  }
} 