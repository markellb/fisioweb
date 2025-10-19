class PaymentMethodData {
  final String id;  //	ID único del método (pm_...)
  final String titular; // Stripe Customer ID. Se asocia si haces attachPaymentMethod a un customer
  final String expiryDate; // Fecha de expiración de la tarjeta (MM/YY)
  final String type; // 'card', 'sepa_debit', etc.
  final String? brand; // 'visa', 'mastercard', etc. (solo para tarjetas)
  final String? last4; // últimos 4 dígitos de la tarjeta
  final String? country; // 'US', 'ES', etc. (solo para tarjetas)
  final String? funding; // 'credit', 'debit', 'prepaid', etc. (solo para tarjetas)
  final String? origin; // 'google_pay', 'apple_pay', null si no aplica. NO LO PROPORCIONA STRIPE
  final String customerId; // Stripe Customer ID. Se asocia si haces attachPaymentMethod a un customer
  final bool isDefault; // true si es el método de pago por defecto. NO LO PROPORCIONA STRIPE
  final DateTime createdAt; // fecha de creación. Stripe lo da como int (UNIX timestamp), hay que pasarlo a DateTime

  PaymentMethodData({
    required this.id,
    required this.titular,
    required this.expiryDate,
    required this.type,
    required this.customerId,
    required this.isDefault,
    required this.createdAt,
    this.brand,
    this.last4,
    this.country,
    this.funding,
    this.origin,
  });
}