class TherapistSpecialtyModel {
  final String therapistId;
  final String specialtyId;
  final double pricePerSession;

  const TherapistSpecialtyModel({
    required this.therapistId,
    required this.specialtyId,
    required this.pricePerSession,
  });

  factory TherapistSpecialtyModel.fromJson(Map<String, dynamic> json) {
    return TherapistSpecialtyModel(
      therapistId: json['therapist_id'] as String,
      specialtyId: json['specialty_id'] as String,
      pricePerSession: (json['price_per_session'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'therapist_id': therapistId,
      'specialty_id': specialtyId,
      'price_per_session': pricePerSession,
    };
  }

  TherapistSpecialtyModel copyWith({
    String? therapistId,
    String? specialtyId,
    double? pricePerSession,
  }) {
    return TherapistSpecialtyModel(
      therapistId: therapistId ?? this.therapistId,
      specialtyId: specialtyId ?? this.specialtyId,
      pricePerSession: pricePerSession ?? this.pricePerSession,
    );
  }
} 