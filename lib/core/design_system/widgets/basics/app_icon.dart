import 'package:flutter/material.dart';
import '../../spacing/app_spacing.dart';

/// Icon sizes that define the dimensions of the icon
enum AppIconSize {
  /// Extra small icon (12px)
  xs,
  /// Small icon (16px)
  sm,
  /// Medium icon (20px)
  md,
  /// Large icon (24px)
  lg,
  /// Extra large icon (32px)
  xl,
}

/// Icon variants that define the visual style of the icon
enum AppIconVariant {
  /// Regular icon
  regular,
  /// Filled icon
  filled,
  /// Outlined icon
  outlined,
  /// Rounded icon
  rounded,
  /// Sharp icon
  sharp,
}

/// A customizable icon widget that supports multiple sizes and variants.
/// 
/// This widget provides a consistent icon design across the application with
/// support for different visual styles and sizes.
class AppIcon extends StatelessWidget {
  /// The icon data to display
  final IconData icon;
  
  /// The size of the icon
  final AppIconSize size;
  
  /// The visual style variant of the icon
  final AppIconVariant variant;
  
  /// The color of the icon
  final Color? color;
  
  /// The background color of the icon (for contained variants)
  final Color? backgroundColor;
  
  /// Whether the icon is contained in a circular background
  final bool isContained;
  
  /// The padding around the icon when contained
  final EdgeInsetsGeometry? containedPadding;
  
  /// The border radius of the container when contained
  final double? containedBorderRadius;
  
  /// The border color of the container when contained
  final Color? containedBorderColor;
  
  /// The border width of the container when contained
  final double? containedBorderWidth;
  
  /// The opacity of the icon
  final double? opacity;
  
  /// The semantic label for the icon
  final String? semanticLabel;
  
  /// The callback when the icon is tapped
  final VoidCallback? onTap;

  /// Creates a new [AppIcon] widget
  const AppIcon({
    super.key,
    required this.icon,
    this.size = AppIconSize.md,
    this.variant = AppIconVariant.regular,
    this.color,
    this.backgroundColor,
    this.isContained = false,
    this.containedPadding,
    this.containedBorderRadius,
    this.containedBorderColor,
    this.containedBorderWidth,
    this.opacity,
    this.semanticLabel,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveColor = color ?? theme.colorScheme.onSurface;
    final effectiveBackgroundColor = backgroundColor ?? theme.colorScheme.surface;
    final effectivePadding = containedPadding ?? EdgeInsets.all(AppSpacing.xs);
    final effectiveBorderRadius = containedBorderRadius ?? AppSpacing.borderRadiusMd;
    final effectiveBorderWidth = containedBorderWidth ?? 1.0;

    Widget iconWidget = Icon(
      _getIconData(),
      size: _getIconSize(),
      color: effectiveColor.withOpacity(opacity ?? 1.0),
      semanticLabel: semanticLabel,
    );

    if (isContained) {
      iconWidget = Container(
        padding: effectivePadding,
        decoration: BoxDecoration(
          color: effectiveBackgroundColor,
          borderRadius: BorderRadius.circular(effectiveBorderRadius),
          border: containedBorderColor != null
              ? Border.all(
                  color: containedBorderColor!,
                  width: effectiveBorderWidth,
                )
              : null,
        ),
        child: iconWidget,
      );
    }

    if (onTap != null) {
      iconWidget = InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(effectiveBorderRadius),
        child: iconWidget,
      );
    }

    return iconWidget;
  }

  /// Returns the icon size based on the selected size
  double _getIconSize() {
    return switch (size) {
      AppIconSize.xs => 12,
      AppIconSize.sm => 16,
      AppIconSize.md => 20,
      AppIconSize.lg => 24,
      AppIconSize.xl => 32,
    };
  }

  /// Returns the appropriate icon data based on the variant
  IconData _getIconData() {
    // This is a simplified example. In a real implementation, you would need to
    // map the base icon to its variant versions. This could be done through a
    // mapping function or by using different icon sets.
    return switch (variant) {
      AppIconVariant.regular => icon,
      AppIconVariant.filled => icon,
      AppIconVariant.outlined => icon,
      AppIconVariant.rounded => icon,
      AppIconVariant.sharp => icon,
    };
  }
} 