import 'package:flutter/material.dart';

/// A customizable multi-page dialog widget that allows users to select options across multiple pages.
class MultiPageDialog extends StatefulWidget {
  /// The title of the dialog
  final String title;

  /// The list of pages to display
  final List<DialogPage> pages;

  /// Whether to automatically advance to the next page when an option is selected
  final bool autoAdvance;

  /// The text to display on the next button
  final String nextButtonText;

  /// The text to display on the finish button
  final String finishButtonText;

  /// The text to display on the cancel button
  final String cancelButtonText;

  /// The style to apply to the next/finish buttons
  final ButtonStyle? buttonStyle;

  /// The padding around the dialog content
  final EdgeInsets contentPadding;

  /// The spacing between options in the grid/list
  final double optionSpacing;

  /// The number of columns in the grid layout
  final int gridCrossAxisCount;

  /// Whether to use a grid layout (true) or list layout (false)
  final bool useGridLayout;

  /// Callback function that returns the selected options when the dialog is closed
  final Function(List<dynamic> selectedOptions)? onComplete;

  /// Callback function when the dialog is cancelled
  final VoidCallback? onCancel;

  const MultiPageDialog({
    Key? key,
    required this.title,
    required this.pages,
    this.autoAdvance = true,
    this.nextButtonText = 'Next',
    this.finishButtonText = 'Finish',
    this.cancelButtonText = 'Cancel',
    this.buttonStyle,
    this.contentPadding = const EdgeInsets.all(16.0),
    this.optionSpacing = 8.0,
    this.gridCrossAxisCount = 2,
    this.useGridLayout = true,
    this.onComplete,
    this.onCancel,
  }) : super(key: key);

  @override
  State<MultiPageDialog> createState() => _MultiPageDialogState();
}

class _MultiPageDialogState extends State<MultiPageDialog> {
  late PageController _pageController;
  int _currentPage = 0;
  List<dynamic> _selectedOptions = [];
  List<int> _selectedIndices = [];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _selectedOptions = List.filled(widget.pages.length, null);
    _selectedIndices = List.filled(widget.pages.length, -1);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _handleOptionSelected(int pageIndex, dynamic option, int optionIndex) {
    setState(() {
      _selectedOptions[pageIndex] = option;
      _selectedIndices[pageIndex] = optionIndex;
    });

    if (widget.autoAdvance && pageIndex < widget.pages.length - 1) {
      _nextPage();
    }
  }

  void _nextPage() {
    if (_currentPage < widget.pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _finish() {
    Navigator.of(context).pop({
      'options': _selectedOptions,
      'indices': _selectedIndices,
    });
    widget.onComplete?.call(_selectedOptions);
  }

  void _cancel() {
    Navigator.of(context).pop();
    widget.onCancel?.call();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        height: MediaQuery.of(context).size.height * 0.6,
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemCount: widget.pages.length,
                itemBuilder: (context, pageIndex) {
                  final page = widget.pages[pageIndex];
                  return Padding(
                    padding: widget.contentPadding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (page.title != null) ...[
                          Text(
                            page.title!,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 16),
                        ],
                        if (page.description != null) ...[
                          Text(page.description!),
                          const SizedBox(height: 16),
                        ],
                        Expanded(
                          child: page.useGridLayout
                              ? GridView.builder(
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: page.gridCrossAxisCount ?? widget.gridCrossAxisCount,
                                    crossAxisSpacing: widget.optionSpacing,
                                    mainAxisSpacing: widget.optionSpacing,
                                  ),
                                  itemCount: page.options.length,
                                  itemBuilder: (context, index) {
                                    final option = page.options[index];
                                    return _buildOption(
                                      option,
                                      pageIndex,
                                      index,
                                      _selectedIndices[pageIndex] == index,
                                    );
                                  },
                                )
                              : ListView.builder(
                                  itemCount: page.options.length,
                                  itemBuilder: (context, index) {
                                    final option = page.options[index];
                                    return _buildOption(
                                      option,
                                      pageIndex,
                                      index,
                                      _selectedIndices[pageIndex] == index,
                                    );
                                  },
                                ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: _cancel,
                  child: Text(widget.cancelButtonText),
                ),
                Row(
                  children: [
                    if (_currentPage > 0)
                      TextButton(
                        onPressed: () => _pageController.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        ),
                        child: const Text('Back'),
                      ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      style: widget.buttonStyle,
                      onPressed: _currentPage < widget.pages.length - 1
                          ? _nextPage
                          : _finish,
                      child: Text(
                        _currentPage < widget.pages.length - 1
                            ? widget.nextButtonText
                            : widget.finishButtonText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(
    Widget option,
    int pageIndex,
    int optionIndex,
    bool isSelected,
  ) {
    return GestureDetector(
      onTap: () => _handleOptionSelected(pageIndex, option, optionIndex),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : Colors.grey.shade300,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: option,
      ),
    );
  }
}

/// Represents a single page in the multi-page dialog
class DialogPage {
  /// The title of the page
  final String? title;

  /// The description of the page
  final String? description;

  /// The list of options to display on this page
  final List<Widget> options;

  /// Whether to use grid layout for this page
  final bool useGridLayout;

  /// Number of columns in grid layout for this page
  final int? gridCrossAxisCount;

  const DialogPage({
    this.title,
    this.description,
    required this.options,
    this.useGridLayout = true,
    this.gridCrossAxisCount,
  });
} 