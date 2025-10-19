import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/patient_question_response_model.dart';

class PatientQuestionResponseRepository {
  final SupabaseClient _client;
  final String _table = 'patient_question_responses';

  PatientQuestionResponseRepository(this._client);

  Future<List<PatientQuestionResponseModel>> getAll() async {
    final response = await _client.from(_table).select();
    return response.map((json) => PatientQuestionResponseModel.fromJson(json)).toList();
  }

  Future<PatientQuestionResponseModel?> getById(String id) async {
    final response = await _client.from(_table).select().eq('id', id).single();
    return response != null ? PatientQuestionResponseModel.fromJson(response) : null;
  }

  Future<List<PatientQuestionResponseModel>> getByAppointmentId(String appointmentId) async {
    final response = await _client.from(_table).select().eq('appointment_id', appointmentId);
    return response.map((json) => PatientQuestionResponseModel.fromJson(json)).toList();
  }

  Future<List<PatientQuestionResponseModel>> getByQuestionOptionId(String questionOptionId) async {
    final response = await _client.from(_table).select().eq('question_option_id', questionOptionId);
    return response.map((json) => PatientQuestionResponseModel.fromJson(json)).toList();
  }

  Future<PatientQuestionResponseModel> create(PatientQuestionResponseModel response) async {
    final result = await _client.from(_table).insert(response.toJson()).select().single();
    return PatientQuestionResponseModel.fromJson(result);
  }

  Future<PatientQuestionResponseModel> update(PatientQuestionResponseModel response) async {
    final result = await _client
        .from(_table)
        .update(response.toJson())
        .eq('id', response.id)
        .select()
        .single();
    return PatientQuestionResponseModel.fromJson(result);
  }

  Future<void> delete(String id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  Future<void> deleteByAppointmentId(String appointmentId) async {
    await _client.from(_table).delete().eq('appointment_id', appointmentId);
  }

  Future<void> deleteByQuestionOptionId(String questionOptionId) async {
    await _client.from(_table).delete().eq('question_option_id', questionOptionId);
  }

  Stream<List<PatientQuestionResponseModel>> streamAll() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .map((events) => events.map((json) => PatientQuestionResponseModel.fromJson(json)).toList());
  }

  Stream<PatientQuestionResponseModel?> streamById(String id) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('id', id)
        .map((events) => events.isNotEmpty ? PatientQuestionResponseModel.fromJson(events.first) : null);
  }

  Stream<List<PatientQuestionResponseModel>> streamByAppointmentId(String appointmentId) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('appointment_id', appointmentId)
        .map((events) => events.map((json) => PatientQuestionResponseModel.fromJson(json)).toList());
  }
} 