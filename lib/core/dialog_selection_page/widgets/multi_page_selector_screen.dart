import 'package:fisioapp/core/design_system/spacing/app_spacing.dart';
import 'package:fisioapp/core/design_system/typography/app_typography.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_card.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_text.dart';
import 'package:flutter/material.dart';
import 'selection_summary.dart';
import 'package:fisioapp/models/question_page.dart';
import 'package:fisioapp/models/question_option.dart';

/// A customizable multi-page screen widget that allows users to select options across multiple pages.
class MultiPageSelector extends StatefulWidget {
  /// The title of the screen
  final String title;

  /// The list of pages to display
  final List<QuestionPage> pages;

  /// Whether to automatically advance to the next page when an option is selected
  final bool autoAdvance;

  /// The text to display on the next button
  final String nextButtonText;

  /// The text to display on the finish button
  final String finishButtonText;

  /// The text to display on the back button
  final String backButtonText;

  /// The style to apply to the next/finish buttons
  final ButtonStyle? buttonStyle;

  /// The padding around the content
  final EdgeInsets contentPadding;

  /// The spacing between options in the grid/list
  final double optionSpacing;

  /// The number of columns in the grid layout
  final int gridCrossAxisCount;

  /// Whether to use a grid layout (true) or list layout (false)
  final bool useGridLayout;

  /// Callback function that returns the selected options when completed
  final Function(Map<String, dynamic> selectedOptions)? onComplete;

  /// Whether to use internal navigation controls
  final bool useInternalControls;

  /// The page controller for external navigation
  final PageController? pageController;

  /// The current page index
  final int? currentPage;

  /// Callback when the current page changes
  final Function(int currentPage)? onPageChanged;

  /// Callback when an option is selected
  final Function(String pageId, dynamic option)? onOptionSelected;

  /// The currently selected options
  final Map<String, dynamic>? selectedOptions;

  const MultiPageSelector({
    Key? key,
    required this.title,
    required this.pages,
    this.autoAdvance = true,
    this.nextButtonText = 'Siguiente',
    this.finishButtonText = 'Finalizar',
    this.backButtonText = 'Atrás',
    this.buttonStyle,
    this.contentPadding = const EdgeInsets.all(16.0),
    this.optionSpacing = 8.0,
    this.gridCrossAxisCount = 2,
    this.useGridLayout = true,
    this.onComplete,
    this.useInternalControls = true,
    this.pageController,
    this.currentPage,
    this.onPageChanged,
    this.onOptionSelected,
    this.selectedOptions,
  }) : super(key: key);

  @override
  State<MultiPageSelector> createState() => _MultiPageSelectorState();
}

class _MultiPageSelectorState extends State<MultiPageSelector> {
  late PageController _pageController;
  late int _currentPage;
  late Map<String, dynamic> _selectedOptions;
  bool _showSummary = false;

  @override
  void initState() {
    super.initState();
    _pageController = widget.pageController ?? PageController();
    _currentPage = widget.currentPage ?? 0;
    _selectedOptions = Map<String, dynamic>.from(widget.selectedOptions ?? {});
    
    // Inicializar el estado isSelected de las opciones basado en las selecciones existentes
    for (var page in widget.pages) {
      if (_selectedOptions.containsKey(page.id)) {
        final selectedValue = _selectedOptions[page.id];
        if (page.allowMultipleSelection) {
          List<dynamic> selections;
          if (selectedValue is List) {
            selections = List<dynamic>.from(selectedValue);
          } else {
            selections = <dynamic>[];
            if (selectedValue != null) {
              selections.add(selectedValue);
            }
          }
          for (var option in page.options) {
            option.isSelected = selections.contains(option.label);
          }
        } else {
          for (var option in page.options) {
            option.isSelected = selectedValue == option.label;
          }
        }
      }
    }
  }

  @override
  void didUpdateWidget(MultiPageSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedOptions != oldWidget.selectedOptions) {
      setState(() {
        _selectedOptions = Map<String, dynamic>.from(widget.selectedOptions ?? {});
        // Actualizar el estado isSelected de las opciones
        for (var page in widget.pages) {
          if (_selectedOptions.containsKey(page.id)) {
            final selectedValue = _selectedOptions[page.id];
            if (page.allowMultipleSelection) {
              List<dynamic> selections;
              if (selectedValue is List) {
                selections = List<dynamic>.from(selectedValue);
              } else {
                selections = <dynamic>[];
                if (selectedValue != null) {
                  selections.add(selectedValue);
                }
              }
              for (var option in page.options) {
                option.isSelected = selections.contains(option.label);
              }
            } else {
              for (var option in page.options) {
                option.isSelected = selectedValue == option.label;
              }
            }
          }
        }
      });
    }
  }

  void _handleOptionSelected(int pageIndex, QuestionOption option) {
    final page = widget.pages[pageIndex];

    setState(() {});

    widget.onOptionSelected?.call(page.id, option.label);

    // Solo avanzar automáticamente si es selección única
    if (!page.allowMultipleSelection && widget.autoAdvance && pageIndex < widget.pages.length - 1) {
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

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _finish() {
    setState(() {
      _showSummary = true;
    });
  }

  void _returnToQuestions() {
    setState(() {
      _showSummary = false;
      _currentPage = widget.pages.length - 1;
    });
    Future.microtask(() {
      if (mounted) {
        _pageController.jumpToPage(_currentPage);
      }
    });
  }

  void _confirmSelections() {
    widget.onComplete?.call(_selectedOptions);
  }

  @override
  Widget build(BuildContext context) {
    if (_showSummary) {
      return Column(
        children: [
          Expanded(
            child: SelectionSummary(
              selectedOptions: _selectedOptions,
              pages: widget.pages,
            ),
          ),
          if (widget.useInternalControls)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: _returnToQuestions,
                    child: const Text('Atrás'),
                  ),
                  ElevatedButton(
                    style: widget.buttonStyle,
                    onPressed: _confirmSelections,
                    child: const Text('Confirmar'),
                  ),
                ],
              ),
            ),
        ],
      );
    }

    return Column(
      children: [
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            onPageChanged: (index) {
              setState(() => _currentPage = index);
              widget.onPageChanged?.call(index);
            },
            itemCount: widget.pages.length,
            itemBuilder: (context, pageIndex) {
              final page = widget.pages[pageIndex];
              return Padding(
                padding: widget.contentPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (page.title != null) ...[
                      AppText(
                        page.title!,
                        style: AppTextStyle.titleSmall,
                        fontWeight: AppFontWeight.bold,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                    ],
                    if (page.description != null) ...[
                      AppText(
                        page.description!,
                        style: AppTextStyle.bodyMedium,
                        fontWeight: AppFontWeight.extraLight,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                    ],
                    Expanded(
                      child: page.useGridLayout
                          ? GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: page.gridCrossAxisCount ??
                                    widget.gridCrossAxisCount,
                                crossAxisSpacing: widget.optionSpacing,
                                mainAxisSpacing: widget.optionSpacing,
                              ),
                              itemCount: page.options.length,
                              itemBuilder: (context, index) {
                                final option = page.options[index];
                                final isSelected = _isOptionSelected(
                                  page.id,
                                  option.label,
                                  page.allowMultipleSelection,
                                );
                                return _buildOption(
                                  option,
                                  pageIndex,
                                  isSelected,
                                );
                              },
                            )
                          : ListView.builder(
                              itemCount: page.options.length,
                              itemBuilder: (context, index) {
                                final option = page.options[index];
                                final isSelected = _isOptionSelected(
                                  page.id,
                                  option.label,
                                  page.allowMultipleSelection,
                                );
                                return _buildOption(
                                  option,
                                  pageIndex,
                                  isSelected,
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
        if (widget.useInternalControls)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_currentPage > 0)
                  TextButton(
                    onPressed: _previousPage,
                    child: Text(widget.backButtonText),
                  )
                else
                  const SizedBox.shrink(),
                Row(
                  children: [
                    TextButton(
                      onPressed: () {
                        widget.onComplete?.call({});
                      },
                      child: const Text('Omitir'),
                    ),
                    const SizedBox(width: AppSpacing.md),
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
          ),
      ],
    );
  }

  Widget _buildOption(
    QuestionOption option,
    int pageIndex,
    bool isSelected,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: () => _handleOptionSelected(pageIndex, option),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xs),
        child: AppCard(
          padding: const EdgeInsets.all(AppSpacing.md),
          borderColor: option.isSelected
              ? colorScheme.primary
              : colorScheme.onSurface.withOpacity(0.2),
          borderWidth: 1,
          backgroundColor: option.isSelected ? colorScheme.primary : colorScheme.surface,
          variant: AppCardVariant.filled,
          child: AppText(
            option.label,
            textAlign: TextAlign.center,
            style: AppTextStyle.bodyMedium,
            color: option.isSelected ? colorScheme.onPrimary : colorScheme.onSurface,
            fontWeight:
                option.isSelected ? AppFontWeight.bold : AppFontWeight.regular,
          ),
        ),
      ),
    );
  }

  bool _isOptionSelected(String pageId, String optionLabel, bool allowMultipleSelection) {
    if (!_selectedOptions.containsKey(pageId)) {
      return false;
    }

    final selectedValue = _selectedOptions[pageId];
    if (allowMultipleSelection) {
      if (selectedValue is List) {
        return selectedValue.contains(optionLabel);
      }
      return false;
    } else {
      return selectedValue == optionLabel;
    }
  }
}



