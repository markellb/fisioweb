import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/payment_method_model.dart';

class PaymentMethodRepository {
  final SupabaseClient _client;
  final String _table = 'payment_methods';

  PaymentMethodRepository(this._client);

  Future<List<PaymentMethodModel>> getAll() async {
    final response = await _client.from(_table).select();
    return response.map((json) => PaymentMethodModel.fromJson(json)).toList();
  }

  Future<PaymentMethodModel?> getById(String id) async {
    final response = await _client.from(_table).select().eq('id', id).single();
    return response != null ? PaymentMethodModel.fromJson(response) : null;
  }

  Future<List<PaymentMethodModel>> getByPatientId(String patientId) async {
    final response = await _client.from(_table).select().eq('patient_id', patientId);
    return response.map((json) => PaymentMethodModel.fromJson(json)).toList();
  }

  Future<PaymentMethodModel?> getDefaultByPatientId(String patientId) async {
    final response = await _client
        .from(_table)
        .select()
        .eq('patient_id', patientId)
        .eq('is_default', true)
        .single();
    return response != null ? PaymentMethodModel.fromJson(response) : null;
  }

  Future<PaymentMethodModel> create(PaymentMethodModel paymentMethod) async {
    final response = await _client.from(_table).insert(paymentMethod.toJson()).select().single();
    return PaymentMethodModel.fromJson(response);
  }

  Future<PaymentMethodModel> update(PaymentMethodModel paymentMethod) async {
    final response = await _client
        .from(_table)
        .update(paymentMethod.toJson())
        .eq('id', paymentMethod.id)
        .select()
        .single();
    return PaymentMethodModel.fromJson(response);
  }

  Future<void> delete(String id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  Future<void> deleteByPatientId(String patientId) async {
    await _client.from(_table).delete().eq('patient_id', patientId);
  }

  Stream<List<PaymentMethodModel>> streamAll() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .map((events) => events.map((json) => PaymentMethodModel.fromJson(json)).toList());
  }

  Stream<PaymentMethodModel?> streamById(String id) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('id', id)
        .map((events) => events.isNotEmpty ? PaymentMethodModel.fromJson(events.first) : null);
  }

  Stream<List<PaymentMethodModel>> streamByPatientId(String patientId) {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('patient_id', patientId)
        .map((events) => events.map((json) => PaymentMethodModel.fromJson(json)).toList());
  }
} 