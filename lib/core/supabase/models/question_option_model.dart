class QuestionOptionModel {
  final String id;
  final String questionPageId;
  final String label;
  final bool isSelected;
  final DateTime createdAt;
  final DateTime updatedAt;

  QuestionOptionModel({
    required this.id,
    required this.questionPageId,
    required this.label,
    required this.isSelected,
    required this.createdAt,
    required this.updatedAt,
  });

  factory QuestionOptionModel.fromJson(Map<String, dynamic> json) {
    return QuestionOptionModel(
      id: json['id'],
      questionPageId: json['question_page_id'],
      label: json['label'],
      isSelected: json['is_selected'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question_page_id': questionPageId,
      'label': label,
      'is_selected': isSelected,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
} 