class PaymentMethodModel {
  final String id;
  final String paymentId;
  final String patientId;
  final String titular;
  final String expiryDate;
  final String type;
  final String? brand;
  final String last4;
  final String? country;
  final String? funding;
  final String? origin;
  final String customerId;
  final bool isDefault;
  final DateTime createdAt;
  final DateTime updatedAt;

  const PaymentMethodModel({
    required this.id,
    required this.paymentId,
    required this.patientId,
    required this.titular,
    required this.expiryDate,
    required this.type,
    this.brand,
    required this.last4,
    this.country,
    this.funding,
    this.origin,
    required this.customerId,
    required this.isDefault,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PaymentMethodModel.fromJson(Map<String, dynamic> json) {
    return PaymentMethodModel(
      id: json['id'] as String,
      paymentId: json['payment_id'] as String,
      patientId: json['patient_id'] as String,
      titular: json['titular'] as String,
      expiryDate: json['expiry_date'] as String,
      type: json['type'] as String,
      brand: json['brand'] as String?,
      last4: json['last4'] as String,
      country: json['country'] as String?,
      funding: json['funding'] as String?,
      origin: json['origin'] as String?,
      customerId: json['customer_id'] as String,
      isDefault: json['is_default'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'payment_id': paymentId,
      'patient_id': patientId,
      'titular': titular,
      'expiry_date': expiryDate,
      'type': type,
      'brand': brand,
      'last4': last4,
      'country': country,
      'funding': funding,
      'origin': origin,
      'customer_id': customerId,
      'is_default': isDefault,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  PaymentMethodModel copyWith({
    String? id,
    String? paymentId,
    String? patientId,
    String? titular,
    String? expiryDate,
    String? type,
    String? brand,
    String? last4,
    String? country,
    String? funding,
    String? origin,
    String? customerId,
    bool? isDefault,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PaymentMethodModel(
      id: id ?? this.id,
      paymentId: paymentId ?? this.paymentId,
      patientId: patientId ?? this.patientId,
      titular: titular ?? this.titular,
      expiryDate: expiryDate ?? this.expiryDate,
      type: type ?? this.type,
      brand: brand ?? this.brand,
      last4: last4 ?? this.last4,
      country: country ?? this.country,
      funding: funding ?? this.funding,
      origin: origin ?? this.origin,
      customerId: customerId ?? this.customerId,
      isDefault: isDefault ?? this.isDefault,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
} 