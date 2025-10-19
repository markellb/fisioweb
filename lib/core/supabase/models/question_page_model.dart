class QuestionPageModel {
  final String id;
  final String therapistId;
  final String specialtyId;
  final String title;
  final String description;
  final bool? useGridLayout;
  final int? gridCrossAxisCount;
  final bool? allowMultipleSelection;
  final int displayOrder;
  final DateTime createdAt;
  final DateTime updatedAt;

  QuestionPageModel({
    required this.id,
    required this.therapistId,
    required this.specialtyId,
    required this.title,
    required this.description,
    this.useGridLayout,
    this.gridCrossAxisCount,
    this.allowMultipleSelection,
    required this.displayOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  factory QuestionPageModel.fromJson(Map<String, dynamic> json) {
    return QuestionPageModel(
      id: json['id'],
      therapistId: json['therapist_id'],
      specialtyId: json['specialty_id'],
      title: json['title'],
      description: json['description'],
      useGridLayout: json['use_grid_layout'],
      gridCrossAxisCount: json['grid_cross_axis_count'],
      allowMultipleSelection: json['allow_multiple_selection'],
      displayOrder: json['display_order'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'therapist_id': therapistId,
      'specialty_id': specialtyId,
      'title': title,
      'description': description,
      'use_grid_layout': useGridLayout,
      'grid_cross_axis_count': gridCrossAxisCount,
      'allow_multiple_selection': allowMultipleSelection,
      'display_order': displayOrder,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
} 