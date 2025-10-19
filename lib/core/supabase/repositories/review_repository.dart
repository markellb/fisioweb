import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/review_model.dart';

class ReviewRepository {
  final SupabaseClient _client;
  final String _table = 'reviews';

  ReviewRepository(this._client);

  Future<List<ReviewModel>> getAll() async {
    final response = await _client.from(_table).select();
    return response.map((json) => ReviewModel.fromJson(json)).toList();
  }

  Future<ReviewModel?> getById(String id) async {
    final response = await _client.from(_table).select().eq('id', id).single();
    return response != null ? ReviewModel.fromJson(response) : null;
  }

  Future<List<ReviewModel>> getByTherapistId(String therapistId) async {
    final response = await _client.from(_table).select().eq('therapist_id', therapistId);
    return response.map((json) => ReviewModel.fromJson(json)).toList();
  }

  Future<List<ReviewModel>> getByPatientId(String patientId) async {
    final response = await _client.from(_table).select().eq('pacient_id', patientId);
    return response.map((json) => ReviewModel.fromJson(json)).toList();
  }

  Future<ReviewModel> create(ReviewModel review) async {
    final response = await _client.from(_table).insert(review.toJson()).select().single();
    return ReviewModel.fromJson(response);
  }

  Future<ReviewModel> update(ReviewModel review) async {
    final response = await _client
        .from(_table)
        .update(review.toJson())
        .eq('id', review.id)
        .select()
        .single();
    return ReviewModel.fromJson(response);
  }

  Future<void> delete(String id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  Future<void> deleteByTherapistId(String therapistId) async {
    await _client.from(_table).delete().eq('therapist_id', therapistId);
  }

  Future<void> deleteByPatientId(String patientId) async {
    await _client.from(_table).delete().eq('pacient_id', patientId);
  }

  Stream<List<ReviewModel>> streamAll() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .map((events) => events.map((json) => ReviewModel.fromJson(json)).toList());
  }

  Stream<ReviewModel?> streamById(String id) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('id', id)
        .map((events) => events.isNotEmpty ? ReviewModel.fromJson(events.first) : null);
  }

  Stream<List<ReviewModel>> streamByTherapistId(String therapistId) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('therapist_id', therapistId)
        .map((events) => events.map((json) => ReviewModel.fromJson(json)).toList());
  }

  Stream<List<ReviewModel>> streamByPatientId(String patientId) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('pacient_id', patientId)
        .map((events) => events.map((json) => ReviewModel.fromJson(json)).toList());
  }
} 