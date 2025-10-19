class AppointmentModel {
  final String id;
  final String therapistId;
  final String pacientId;
  final String specialty;
  final DateTime dateTime;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  const AppointmentModel({
    required this.id,
    required this.therapistId,
    required this.pacientId,
    required this.specialty,
    required this.dateTime,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['id'] as String,
      therapistId: json['therapist_id'] as String,
      pacientId: json['pacient_id'] as String,
      specialty: json['specialty'] as String,
      dateTime: DateTime.parse(json['date_time'] as String),
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'therapist_id': therapistId,
      'pacient_id': pacientId,
      'specialty': specialty,
      'date_time': dateTime.toIso8601String(),
      'status': status,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  AppointmentModel copyWith({
    String? id,
    String? therapistId,
    String? pacientId,
    String? specialty,
    DateTime? dateTime,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AppointmentModel(
      id: id ?? this.id,
      therapistId: therapistId ?? this.therapistId,
      pacientId: pacientId ?? this.pacientId,
      specialty: specialty ?? this.specialty,
      dateTime: dateTime ?? this.dateTime,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
} 