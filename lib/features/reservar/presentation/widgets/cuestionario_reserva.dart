import 'package:fisioapp/models/question_page.dart';
import 'package:flutter/material.dart';
import '../../../../core/dialog_selection_page/widgets/multi_page_selector_screen.dart';

class CuestionarioReserva extends StatefulWidget {
  /// The initial page to show in the questionnaire
  final int showPageNumber;
  
  /// Whether to use internal navigation controls
  final bool useInternalControls;
  
  /// The pages to display in the questionnaire
  final List<QuestionPage> pages;
  
  /// Callback when the questionnaire is completed
  final Function(Map<String, dynamic> selectedOptions)? onComplete;
  
  /// Callback when the current page changes
  final Function(int currentPage)? onPageChanged;
  
  /// Callback when an option is selected
  final Function(String pageId, dynamic option)? onOptionSelected;

  const CuestionarioReserva({
    super.key,
    this.showPageNumber = 0,
    this.useInternalControls = true,
    required this.pages,
    this.onComplete,
    this.onPageChanged,
    this.onOptionSelected,
  });

  @override
  State<CuestionarioReserva> createState() => _CuestionarioReservaState();
}

class _CuestionarioReservaState extends State<CuestionarioReserva> {
  late PageController _pageController;
  late int _currentPage;
  Map<String, dynamic> _selectedOptions = {};

  @override
  void initState() {
    super.initState();
    _currentPage = widget.showPageNumber;
    _pageController = PageController(initialPage: widget.showPageNumber);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _handlePageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
    widget.onPageChanged?.call(page);
  }

  void _handleOptionSelected(String pageId, dynamic option) {
    setState(() {
      _selectedOptions[pageId] = option;
    });
    widget.onOptionSelected?.call(pageId, option);
  }

  void _handleComplete(Map<String, dynamic> selectedOptions) {
    widget.onComplete?.call(selectedOptions);
  }

  @override
  Widget build(BuildContext context) {
    return MultiPageSelector(
      title: 'Evaluación Inicial',
      pages: widget.pages,
      onComplete: _handleComplete,
      useInternalControls: widget.useInternalControls,
      pageController: _pageController,
      currentPage: _currentPage,
      onPageChanged: _handlePageChanged,
      onOptionSelected: _handleOptionSelected,
      selectedOptions: _selectedOptions,
    );
  }
} 