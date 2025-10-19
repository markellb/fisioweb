import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/appointment_model.dart';

class AppointmentRepository {
  final SupabaseClient _client;
  final String _table = 'appointments';

  AppointmentRepository(this._client);

  Future<List<AppointmentModel>> getAll() async {
    final response = await _client.from(_table).select();
    return response.map((json) => AppointmentModel.fromJson(json)).toList();
  }

  Future<AppointmentModel?> getById(String id) async {
    final response = await _client.from(_table).select().eq('id', id).single();
    return response != null ? AppointmentModel.fromJson(response) : null;
  }

  Future<List<AppointmentModel>> getByTherapistId(String therapistId) async {
    final response = await _client.from(_table).select().eq('therapist_id', therapistId);
    return response.map((json) => AppointmentModel.fromJson(json)).toList();
  }

  Future<List<AppointmentModel>> getByPatientId(String patientId) async {
    final response = await _client.from(_table).select().eq('pacient_id', patientId);
    return response.map((json) => AppointmentModel.fromJson(json)).toList();
  }

  Future<AppointmentModel> create(AppointmentModel appointment) async {
    final response = await _client.from(_table).insert(appointment.toJson()).select().single();
    return AppointmentModel.fromJson(response);
  }

  Future<AppointmentModel> update(AppointmentModel appointment) async {
    final response = await _client
        .from(_table)
        .update(appointment.toJson())
        .eq('id', appointment.id)
        .select()
        .single();
    return AppointmentModel.fromJson(response);
  }

  Future<void> delete(String id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  Stream<List<AppointmentModel>> streamAll() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .map((events) => events.map((json) => AppointmentModel.fromJson(json)).toList());
  }

  Stream<AppointmentModel?> streamById(String id) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('id', id)
        .map((events) => events.isNotEmpty ? AppointmentModel.fromJson(events.first) : null);
  }

  Stream<List<AppointmentModel>> streamByTherapistId(String therapistId) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('therapist_id', therapistId)
        .map((events) => events.map((json) => AppointmentModel.fromJson(json)).toList());
  }

  Stream<List<AppointmentModel>> streamByPatientId(String patientId) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('pacient_id', patientId)
        .map((events) => events.map((json) => AppointmentModel.fromJson(json)).toList());
  }
} 