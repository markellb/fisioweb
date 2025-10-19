import 'package:fisioapp/models/question_page.dart';
import 'package:flutter/material.dart';
import 'package:fisioapp/core/design_system/spacing/app_spacing.dart';
import 'package:fisioapp/core/design_system/typography/app_typography.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_text.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_card.dart';
import 'multi_page_selector_screen.dart';

class SelectionSummary extends StatelessWidget {
  final Map<String, dynamic> selectedOptions;
  final List<QuestionPage> pages;

  const SelectionSummary({
    super.key,
    required this.selectedOptions,
    required this.pages,
  });

  String _getOptionLabel(String pageId, dynamic value) {
    final page = pages.firstWhere((p) => p.id == pageId);
    final option = page.options.firstWhere((o) => o == value);
    return option.label;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              'Resumen del cuestionario de síntomas',
              style: AppTextStyle.titleMedium,
              fontWeight: AppFontWeight.bold,
            ),
            const SizedBox(height: AppSpacing.lg),
            ...pages.map((page) {
              final selections = selectedOptions[page.id];
              if (selections == null || 
                  (selections is List && selections.isEmpty)) {
                return const SizedBox.shrink();
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    page.title ?? 'Sin título',
                    style: AppTextStyle.titleSmall,
                    fontWeight: AppFontWeight.semiBold,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (selections is List)
                    ...selections.map((value) => _buildSelectionItem(
                          context,
                          _getOptionLabel(page.id, value),
                        ))
                  else
                    _buildSelectionItem(
                      context,
                      _getOptionLabel(page.id, selections),
                    ),
                  const SizedBox(height: AppSpacing.lg),
                ],
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionItem(BuildContext context, String label) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: AppCard(
        padding: const EdgeInsets.all(AppSpacing.md),
        borderColor: colorScheme.primary.withOpacity(0.2),
        borderWidth: 1,
        backgroundColor: colorScheme.surface,
        variant: AppCardVariant.filled,
        child: Row(
          children: [
            //Icon(
            //  Icons.check_circle,
            //  color: colorScheme.primary,
            //  size: 20,
            //),
            //const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: AppText(
                label,
                style: AppTextStyle.bodyMedium,
                color: colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
} 