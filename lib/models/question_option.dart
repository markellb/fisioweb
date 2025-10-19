/// Represents a single option in a question page
class QuestionOption {
  /// The label to display
  final String label;

  /// The value to return when selected
  bool isSelected;

  QuestionOption({
    required this.label,
    this.isSelected = false,
  });
}