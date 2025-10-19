import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/payment_method_model.dart';
import '../repositories/payment_method_repository.dart';
import '../supabase_client.dart';

final paymentMethodRepositoryProvider = Provider((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return PaymentMethodRepository(supabase);
});

class PaymentMethodNotifier extends StateNotifier<List<PaymentMethodModel>> {
  final PaymentMethodRepository _repository;

  PaymentMethodNotifier(this._repository) : super([]) {
    _loadPaymentMethods();
    _listenToPaymentMethods();
  }

  Future<void> _loadPaymentMethods() async {
    final paymentMethods = await _repository.getAll();
    state = paymentMethods;
  }

  void _listenToPaymentMethods() {
    _repository.streamAll().listen((data) {
      state = data;
    });
  }

  List<PaymentMethodModel> getAllPaymentMethods() => state;

  List<PaymentMethodModel> getPaymentMethodsByPacient(String pacientId) {
    return state.where((method) => method.patientId == pacientId).toList();
  }

  List<PaymentMethodModel> getPaymentMethodsByType(String type) {
    return state.where((method) => method.type == type).toList();
  }

  Future<void> addPaymentMethod(PaymentMethodModel paymentMethod) async {
    await _repository.create(paymentMethod);
  }

  Future<void> deletePaymentMethod(String id) async {
    await _repository.delete(id);
  }

  Future<void> updatePaymentMethod(PaymentMethodModel paymentMethod) async {
    await _repository.update(paymentMethod);
  }
}

final paymentMethodNotifierProvider =
    StateNotifierProvider<PaymentMethodNotifier, List<PaymentMethodModel>>((ref) {
  final repo = ref.watch(paymentMethodRepositoryProvider);
  return PaymentMethodNotifier(repo);
}); 