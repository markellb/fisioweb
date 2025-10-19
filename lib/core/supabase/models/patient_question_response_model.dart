class PatientQuestionResponseModel {
  final String id;
  final String appointmentId;
  final String questionOptionId;
  final DateTime createdAt;

  PatientQuestionResponseModel({
    required this.id,
    required this.appointmentId,
    required this.questionOptionId,
    required this.createdAt,
  });

  factory PatientQuestionResponseModel.fromJson(Map<String, dynamic> json) {
    return PatientQuestionResponseModel(
      id: json['id'],
      appointmentId: json['appointment_id'],
      questionOptionId: json['question_option_id'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'appointment_id': appointmentId,
      'question_option_id': questionOptionId,
      'created_at': createdAt.toIso8601String(),
    };
  }
} 