import 'package:flutter/material.dart';
import '../widgets/multi_page_dialog.dart';

/// Service class for showing the multi-page dialog
class DialogService {
  /// Shows a multi-page dialog and returns the selected options and their indices
  static Future<Map<String, dynamic>?> showMultiPageDialog({
    required BuildContext context,
    required String title,
    required List<DialogPage> pages,
    bool autoAdvance = true,
    String nextButtonText = 'Next',
    String finishButtonText = 'Finish',
    String cancelButtonText = 'Cancel',
    ButtonStyle? buttonStyle,
    EdgeInsets contentPadding = const EdgeInsets.all(16.0),
    double optionSpacing = 8.0,
    int gridCrossAxisCount = 2,
    bool useGridLayout = true,
    Function(List<dynamic> selectedOptions)? onComplete,
    VoidCallback? onCancel,
  }) {
    return showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => MultiPageDialog(
        title: title,
        pages: pages,
        autoAdvance: autoAdvance,
        nextButtonText: nextButtonText,
        finishButtonText: finishButtonText,
        cancelButtonText: cancelButtonText,
        buttonStyle: buttonStyle,
        contentPadding: contentPadding,
        optionSpacing: optionSpacing,
        gridCrossAxisCount: gridCrossAxisCount,
        useGridLayout: useGridLayout,
        onComplete: onComplete,
        onCancel: onCancel,
      ),
    );
  }
} 