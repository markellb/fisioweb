import 'package:fisioapp/models/question_option.dart';

/// Represents a single page in the multi-page selector
class QuestionPage {
  /// Unique identifier for the page
  final String id;

  /// The title of the page
  final String? title;

  /// The description of the page
  final String? description;

  /// The list of options to display on this page
  final List<QuestionOption> options;

  /// Whether to use grid layout for this page
  final bool useGridLayout;

  /// Number of columns in grid layout for this page
  final int? gridCrossAxisCount;

  /// Whether to allow multiple selections
  final bool allowMultipleSelection;

  const QuestionPage({
    required this.id,
    this.title,
    this.description,
    required this.options,
    this.useGridLayout = true,
    this.gridCrossAxisCount,
    this.allowMultipleSelection = false,
  });
}
