import 'package:flutter/material.dart';
import '../../spacing/app_spacing.dart';
import 'app_chip.dart';

/// Chip selector sizes that define the dimensions of the chips
enum AppChipSelectorSize {
  /// Small chips with smaller text and padding
  small,
  /// Medium chips with standard text and padding
  medium,
  /// Large chips with larger text and padding
  large,
}

/// Chip selector variants that define the visual style
enum AppChipSelectorVariant {
  /// Filled chips with background color
  filled,
  /// Outlined chips with border
  outlined,
  /// Elevated chips with shadow
  elevated,
}

/// Data class that holds the information for each chip option
class ChipOption {
  /// The short text to display when the chip is not selected
  final String shortText;
  
  /// The long text to display when the chip is selected
  final String longText;
  
  /// Optional icon to display before the text
  final IconData? icon;
  
  /// Optional value associated with this option
  final dynamic value;

  const ChipOption({
    required this.shortText,
    required this.longText,
    this.icon,
    this.value,
  });
}

/// A customizable chip selector widget that supports multiple options and states.
/// 
/// This widget provides a consistent chip selector design across the application with
/// support for different visual styles and states.
class AppChipSelector extends StatelessWidget {
  /// The list of options to display as chips
  final List<ChipOption> options;
  
  /// The currently selected option index
  final int selectedIndex;
  
  /// The callback when an option is selected
  final ValueChanged<int> onSelected;
  
  /// The size of the chips
  final AppChipSelectorSize size;
  
  /// The visual style variant
  final AppChipSelectorVariant variant;
  
  /// Whether the chips should be fully rounded
  final bool isFullyRounded;
  
  /// The background color of selected chips
  final Color? selectedBackgroundColor;
  
  /// The text color of selected chips
  final Color? selectedTextColor;
  
  /// The background color of unselected chips
  final Color? unselectedBackgroundColor;
  
  /// The text color of unselected chips
  final Color? unselectedTextColor;
  
  /// The border color of the chips
  final Color? borderColor;
  
  /// The border width of the chips
  final double? borderWidth;
  
  /// The spacing between chips
  final double? spacing;
  
  /// Whether to show borders on the chips
  final bool showBorder;
  
  /// The main axis alignment of the chips
  final MainAxisAlignment mainAxisAlignment;
  
  /// The cross axis alignment of the chips
  final CrossAxisAlignment crossAxisAlignment;

  /// Creates a new [AppChipSelector] widget
  const AppChipSelector({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onSelected,
    this.size = AppChipSelectorSize.medium,
    this.variant = AppChipSelectorVariant.filled,
    this.isFullyRounded = false,
    this.selectedBackgroundColor,
    this.selectedTextColor,
    this.unselectedBackgroundColor,
    this.unselectedTextColor,
    this.borderColor,
    this.borderWidth = 1,
    this.spacing,
    this.showBorder = true,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveSpacing = spacing ?? AppSpacing.sm;

    return Wrap(
      spacing: effectiveSpacing,
      runSpacing: effectiveSpacing,
      alignment: WrapAlignment.start,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: List.generate(
        options.length,
        (index) => _buildChip(context, index, theme),
      ),
    );
  }

  Widget _buildChip(BuildContext context, int index, ThemeData theme) {
    final isSelected = index == selectedIndex;
    final option = options[index];
    final effectiveBackgroundColor = isSelected
        ? (selectedBackgroundColor ?? theme.colorScheme.primary)
        : (unselectedBackgroundColor ?? theme.colorScheme.surfaceVariant);
    final effectiveTextColor = isSelected
        ? (selectedTextColor ?? theme.colorScheme.onPrimary)
        : (unselectedTextColor ?? theme.colorScheme.onSurfaceVariant);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: AppChip(
        label: isSelected ? option.longText : option.shortText,
        leadingIcon: option.icon,
        isSelected: isSelected,
        size: _getChipSize(),
        variant: _getChipVariant(),
        isFullyRounded: isFullyRounded,
        backgroundColor: effectiveBackgroundColor,
        textColor: effectiveTextColor,
        showBorder: showBorder,
        borderColor: borderColor,
        borderWidth: borderWidth,
        onSelected: (_) => onSelected(index),
      ),
    );
  }

  AppChipSize _getChipSize() {
    return switch (size) {
      AppChipSelectorSize.small => AppChipSize.small,
      AppChipSelectorSize.medium => AppChipSize.medium,
      AppChipSelectorSize.large => AppChipSize.large,
    };
  }

  AppChipVariant _getChipVariant() {
    return switch (variant) {
      AppChipSelectorVariant.filled => AppChipVariant.filled,
      AppChipSelectorVariant.outlined => AppChipVariant.outlined,
      AppChipSelectorVariant.elevated => AppChipVariant.elevated,
    };
  }
} 