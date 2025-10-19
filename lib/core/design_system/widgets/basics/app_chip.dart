import 'package:flutter/material.dart';
import '../../spacing/app_spacing.dart';

/// Chip variants that define the visual style of the chip
enum AppChipVariant {
  /// Filled chip with background color
  filled,
  /// Outlined chip with border
  outlined,
  /// Elevated chip with shadow
  elevated,
}

/// Chip sizes that define the dimensions and text size
enum AppChipSize {
  /// Small chip with smaller text and padding
  small,
  /// Medium chip with standard text and padding
  medium,
  /// Large chip with larger text and padding
  large,
}

/// A customizable chip widget that supports multiple variants and states.
/// 
/// This widget provides a consistent chip design across the application with
/// support for different visual styles and interactive states.
class AppChip extends StatefulWidget {
  /// The label text of the chip
  final String? label;
  
  /// The widget to display as content of the chip
  final Widget? child;
  
  /// The visual style variant of the chip
  final AppChipVariant variant;
  
  /// The size of the chip
  final AppChipSize size;
  
  /// Whether the chip should be fully rounded
  final bool isFullyRounded;
  
  /// The background color of the chip
  final Color? backgroundColor;
  
  /// The text color of the chip
  final Color? textColor;
  
  /// The icon to display before the label
  final IconData? leadingIcon;
  
  /// The icon to display after the label
  final IconData? trailingIcon;
  
  /// Whether the chip is selected
  final bool isSelected;
  
  /// Whether the chip is enabled
  final bool isEnabled;
  
  /// Whether to show a checkmark when selected
  final bool showCheckmark;
  
  /// Whether to show the border
  final bool showBorder;
  
  /// The border color of the chip
  final Color? borderColor;
  
  /// The border width of the chip
  final double? borderWidth;
  
  /// The callback when the chip is tapped
  final ValueChanged<bool>? onSelected;
  
  /// The callback when the chip is deleted
  final VoidCallback? onDeleted;

  /// Creates a new [AppChip] widget
  const AppChip({
    super.key,
    this.label,
    this.child,
    this.variant = AppChipVariant.filled,
    this.size = AppChipSize.medium,
    this.isFullyRounded = false,
    this.backgroundColor,
    this.textColor,
    this.leadingIcon,
    this.trailingIcon,
    this.isSelected = false,
    this.isEnabled = true,
    this.showCheckmark = true,
    this.showBorder = true,
    this.borderColor,
    this.borderWidth,
    this.onSelected,
    this.onDeleted,
  }) : assert(label != null || child != null, 'Either label or child must be provided');

  @override
  State<AppChip> createState() => _AppChipState();
}

class _AppChipState extends State<AppChip> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppSpacing.transitionDuration,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
    _opacityAnimation = Tween<double>(begin: 1.0, end: 0.7).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (!widget.isEnabled) return;
    
    _controller.forward().then((_) {
      _controller.reverse();
    });
    
    widget.onSelected?.call(!widget.isSelected);
  }

  /// Returns the padding based on the chip size
  EdgeInsets _getPadding() {
    return switch (widget.size) {
      AppChipSize.small => EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
      AppChipSize.medium => EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
      AppChipSize.large => EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
    };
  }

  /// Returns the text style based on the chip size
  TextStyle? _getTextStyle(BuildContext context) {
    final baseStyle = Theme.of(context).textTheme.labelLarge;
    return switch (widget.size) {
      AppChipSize.small => baseStyle?.copyWith(
          fontSize: 12,
          height: 1.2,
        ),
      AppChipSize.medium => baseStyle?.copyWith(
          fontSize: 14,
          height: 1.3,
        ),
      AppChipSize.large => baseStyle?.copyWith(
          fontSize: 16,
          height: 1.4,
        ),
    };
  }

  /// Returns the icon size based on the chip size
  double _getIconSize() {
    return switch (widget.size) {
      AppChipSize.small => AppSpacing.iconSizeSm,
      AppChipSize.medium => AppSpacing.iconSizeMd,
      AppChipSize.large => AppSpacing.iconSizeLg,
    };
  }

  /// Returns the border radius based on the chip style
  double _getBorderRadius() {
    if (widget.isFullyRounded) {
      return switch (widget.size) {
        AppChipSize.small => 12,
        AppChipSize.medium => 16,
        AppChipSize.large => 20,
      };
    }
    return AppSpacing.borderRadiusMd;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final effectiveColor = widget.backgroundColor ?? colorScheme.primary;
    final effectiveTextColor = widget.textColor ?? _getForegroundColor(context, effectiveColor);
    final isSelected = widget.isSelected;
    final isEnabled = widget.isEnabled;

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      onTap: _handleTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: _getBackgroundColor(context, effectiveColor),
          borderRadius: BorderRadius.circular(_getBorderRadius()),
          border: widget.showBorder ? Border.all(
            color: isSelected ? Colors.transparent : widget.borderColor ?? colorScheme.outline,
            width: widget.borderWidth ?? 1.0,
          ) : null,
          boxShadow: widget.variant == AppChipVariant.elevated
              ? [
                  BoxShadow(
                    color: colorScheme.shadow.withOpacity(0.1),
                    blurRadius: AppSpacing.shadowBlur,
                    offset: Offset(0, AppSpacing.shadowOffset),
                  ),
                ]
              : null,
        ),
        padding: _getPadding(),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.leadingIcon != null) ...[
              Icon(
                widget.leadingIcon,
                size: _getIconSize(),
                color: effectiveTextColor,
              ),
              SizedBox(width: AppSpacing.xs),
            ],
            if (widget.child != null)
              widget.child!
            else
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                style: _getTextStyle(context)?.copyWith(
                  color: effectiveTextColor,
                ) ?? const TextStyle(),
                child: Text(widget.label ?? ''),
              ),
            if (widget.trailingIcon != null || (isSelected && widget.showCheckmark)) ...[
              SizedBox(width: AppSpacing.xs),
              Icon(
                widget.trailingIcon ?? Icons.check,
                size: _getIconSize(),
                color: effectiveTextColor,
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Returns the background color based on the current variant and state
  Color _getBackgroundColor(BuildContext context, Color effectiveColor) {
    final theme = Theme.of(context);
    if (!widget.isEnabled) {
      return theme.colorScheme.surfaceVariant;
    }

    return switch (widget.variant) {
      AppChipVariant.filled => widget.isSelected
          ? effectiveColor
          : effectiveColor.withOpacity(0.1),
      AppChipVariant.outlined => Colors.transparent,
      AppChipVariant.elevated => theme.colorScheme.surface,
    };
  }

  /// Returns the foreground color based on the current variant and state
  Color _getForegroundColor(BuildContext context, Color effectiveColor) {
    final theme = Theme.of(context);
    if (!widget.isEnabled) {
      return theme.colorScheme.onSurfaceVariant;
    }

    return switch (widget.variant) {
      AppChipVariant.filled => widget.isSelected
          ? theme.colorScheme.onPrimary
          : effectiveColor,
      AppChipVariant.outlined => effectiveColor,
      AppChipVariant.elevated => effectiveColor,
    };
  }
} 