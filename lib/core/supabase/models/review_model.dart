class ReviewModel {
  final String id;
  final String therapistId;
  final String pacientId;
  final String content;
  final int rating;
  final DateTime createdAt;

  ReviewModel({
    required this.id,
    required this.therapistId,
    required this.pacientId,
    required this.content,
    required this.rating,
    required this.createdAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'],
      therapistId: json['therapist_id'],
      pacientId: json['pacient_id'],
      content: json['content'],
      rating: json['rating'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'therapist_id': therapistId,
      'pacient_id': pacientId,
      'content': content,
      'rating': rating,
      'created_at': createdAt.toIso8601String(),
    };
  }
} 