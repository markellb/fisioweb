import 'package:fisioapp/models/payment_method_data.dart';
import 'package:fisioapp/data/startup_data.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PaymentMethodsNotifier extends StateNotifier<List<PaymentMethodData>> {
  PaymentMethodsNotifier() : super(mockPatients.firstWhere((p) => p.id == myID).paymentMethods);

  void addPaymentMethod(PaymentMethodData paymentMethod) {
    state = [...state, paymentMethod];
  }

  void updatePaymentMethod(PaymentMethodData updatedPaymentMethod) {
    state = state.map((paymentMethod) {
      return paymentMethod.id == updatedPaymentMethod.id 
          ? updatedPaymentMethod 
          : paymentMethod;
    }).toList();
  }

  void removePaymentMethod(String paymentMethodId) {
    state = state.where((paymentMethod) => 
        paymentMethod.id != paymentMethodId).toList();
  }

  PaymentMethodData? getPaymentMethodById(String id) {
    try {
      return state.firstWhere((paymentMethod) => paymentMethod.id == id);
    } catch (e) {
      return null;
    }
  }

  List<PaymentMethodData> getPaymentMethodsByCustomer(String customerId) {
    return state.where((paymentMethod) => 
        paymentMethod.customerId == customerId).toList();
  }

  List<PaymentMethodData> getDefaultPaymentMethods() {
    return state.where((paymentMethod) => paymentMethod.isDefault).toList();
  }

  List<PaymentMethodData> getPaymentMethodsByType(String type) {
    return state.where((paymentMethod) => 
        paymentMethod.type == type).toList();
  }
}

final paymentMethodsProvider =
    StateNotifierProvider<PaymentMethodsNotifier, List<PaymentMethodData>>((ref) {
  return PaymentMethodsNotifier();
}); 