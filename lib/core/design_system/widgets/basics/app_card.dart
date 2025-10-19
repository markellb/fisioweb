import 'package:flutter/material.dart';
import '../../spacing/app_spacing.dart';

/// Card variants that define the visual style of the card
enum AppCardVariant {
  /// Elevated card with shadow
  elevated,
  /// Filled card with background color
  filled,
  /// Outlined card with border
  outlined,
}

/// A customizable card widget that supports multiple variants and states.
/// 
/// This widget provides a consistent card design across the application with
/// support for different visual styles and interactive states.
class AppCard extends StatelessWidget {
  /// The child widget to display inside the card
  final Widget child;
  
  /// The visual style variant of the card
  final AppCardVariant variant;
  
  /// The padding around the child
  final EdgeInsetsGeometry? padding;
  
  /// The margin around the card
  final EdgeInsetsGeometry? margin;
  
  /// Whether the card is clickable
  final bool isClickable;

  /// Whether the card should expand to fill available width
  final bool expandWidth;

  /// The background color of the card
  final Color? backgroundColor;

  /// The border color of the card
  final Color? borderColor;

  /// The border width of the card
  final double? borderWidth;

  /// The border radius of the card
  final double? borderRadius;

  /// The shadow color of the card
  final Color? shadowColor;

  /// The shadow blur radius of the card
  final double? shadowBlurRadius;

  /// The shadow offset of the card
  final Offset? shadowOffset;

  /// The elevation of the card (affects shadow intensity)
  final double? elevation;
  
  /// The callback when the card is tapped
  final VoidCallback? onTap;

  /// Creates a new [AppCard] widget
  const AppCard({
    super.key,
    required this.child,
    this.variant = AppCardVariant.elevated,
    this.padding,
    this.margin,
    this.isClickable = false,
    this.expandWidth = true,
    this.backgroundColor,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
    this.shadowColor,
    this.shadowBlurRadius,
    this.shadowOffset,
    this.elevation,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectivePadding = padding ?? EdgeInsets.all(AppSpacing.xs);
    final effectiveMargin = margin ?? EdgeInsets.zero;
    final effectiveBorderRadius = borderRadius ?? AppSpacing.borderRadiusMd;
    final effectiveBorderWidth = borderWidth ?? 1.0;
    final effectiveShadowBlurRadius = shadowBlurRadius ?? AppSpacing.shadowBlur;
    final effectiveShadowOffset = shadowOffset ?? Offset(0, AppSpacing.shadowOffset);
    final effectiveElevation = elevation ?? 1.0;

    return Container(
      margin: effectiveMargin,
      width: expandWidth ? double.infinity : null,
      child: Material(
        color: Colors.transparent,
        elevation: variant == AppCardVariant.elevated ? effectiveElevation : 0,
        shadowColor: shadowColor ?? theme.colorScheme.shadow,
        borderRadius: BorderRadius.circular(effectiveBorderRadius),
        child: InkWell(
          onTap: isClickable ? onTap : null,
          borderRadius: BorderRadius.circular(effectiveBorderRadius),
          child: Container(
            padding: effectivePadding,
            decoration: BoxDecoration(
              color: backgroundColor ?? _getBackgroundColor(theme),
              borderRadius: BorderRadius.circular(effectiveBorderRadius),
              border: variant == AppCardVariant.outlined || borderColor != null
                  ? Border.all(
                      color: borderColor ?? theme.colorScheme.outline,
                      width: effectiveBorderWidth,
                    )
                  : null,
              boxShadow: variant == AppCardVariant.elevated
                  ? [
                      BoxShadow(
                        color: (shadowColor ?? theme.colorScheme.shadow).withOpacity(0.1 * effectiveElevation),
                        blurRadius: effectiveShadowBlurRadius,
                        offset: effectiveShadowOffset,
                      ),
                    ]
                  : null,
            ),
            child: child,
          ),
        ),
      ),
    );
  }

  /// Returns the background color based on the current variant
  Color _getBackgroundColor(ThemeData theme) {
    return switch (variant) {
      AppCardVariant.elevated => theme.colorScheme.surface,
      AppCardVariant.filled => theme.colorScheme.surfaceVariant,
      AppCardVariant.outlined => theme.colorScheme.surface,
    };
  }
} 