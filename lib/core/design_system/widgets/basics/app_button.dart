import 'package:flutter/material.dart';
import '../../spacing/app_spacing.dart';

/// Button variants that define the visual style of the button
enum AppButtonVariant {
  /// Primary button with filled background
  primary,
  /// Secondary button with outlined style
  secondary,
  /// Tertiary button with minimal styling
  tertiary,
  /// Error button with error color
  error,
  /// Success button with success color
  success,
  /// Text button with no background
  text,
}

/// Button sizes that define the dimensions of the button
enum AppButtonSize {
  /// Small button (32dp height)
  sm,
  /// Medium button (40dp height)
  md,
  /// Large button (48dp height)
  lg,
}

/// A customizable button widget that supports multiple variants, sizes, and states.
/// 
/// This widget provides a consistent button design across the application with
/// support for different visual styles, sizes, and interactive states.
class AppButton extends StatelessWidget {
  /// The text to display on the button
  final String label;
  
  /// Callback function when the button is pressed
  final VoidCallback? onPressed;
  
  /// The visual style variant of the button
  final AppButtonVariant variant;
  
  /// The size of the button
  final AppButtonSize size;
  
  /// Whether the button is in a loading state
  final bool isLoading;
  
  /// Whether the button should expand to fill the available width
  final bool isFullWidth;
  
  /// Optional icon to display alongside the text
  final IconData? icon;

  /// Custom background color that overrides the variant color
  final Color? backgroundColor;

  /// Custom foreground color that overrides the variant color
  final Color? foregroundColor;

  /// Custom border radius for the button corners
  final double? borderRadius;

  /// Creates a new [AppButton] widget
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.md,
    this.isLoading = false,
    this.isFullWidth = false,
    this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    Color getBackgroundColor() {
      if (backgroundColor != null) return backgroundColor!;
      
      switch (variant) {
        case AppButtonVariant.primary:
          return colorScheme.primary;
        case AppButtonVariant.secondary:
          return colorScheme.secondary;
        case AppButtonVariant.tertiary:
          return colorScheme.tertiary;
        case AppButtonVariant.error:
          return colorScheme.error;
        case AppButtonVariant.success:
          return colorScheme.primary;
        case AppButtonVariant.text:
          return Colors.transparent;
      }
    }

    Color getForegroundColor() {
      if (foregroundColor != null) return foregroundColor!;
      
      switch (variant) {
        case AppButtonVariant.primary:
          return colorScheme.onPrimary;
        case AppButtonVariant.secondary:
          return colorScheme.onSecondary;
        case AppButtonVariant.tertiary:
          return colorScheme.onTertiary;
        case AppButtonVariant.error:
          return colorScheme.onError;
        case AppButtonVariant.success:
          return colorScheme.onPrimary;
        case AppButtonVariant.text:
          return colorScheme.primary;
      }
    }

    double getHeight() {
      switch (size) {
        case AppButtonSize.sm:
          return 32;
        case AppButtonSize.md:
          return 40;
        case AppButtonSize.lg:
          return 48;
      }
    }

    double getIconSize() {
      switch (size) {
        case AppButtonSize.sm:
          return 16;
        case AppButtonSize.md:
          return 20;
        case AppButtonSize.lg:
          return 24;
      }
    }

    double getFontSize() {
      switch (size) {
        case AppButtonSize.sm:
          return 14;
        case AppButtonSize.md:
          return 16;
        case AppButtonSize.lg:
          return 18;
      }
    }

    final buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: getBackgroundColor(),
      foregroundColor: getForegroundColor(),
      disabledBackgroundColor: colorScheme.surfaceVariant,
      disabledForegroundColor: colorScheme.onSurfaceVariant,
      elevation: variant == AppButtonVariant.text ? 0 : 1,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      minimumSize: Size(0, getHeight()),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius ?? 8),
      ),
    );

    Widget buttonContent = Row(
      mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading)
          SizedBox(
            width: getIconSize(),
            height: getIconSize(),
            child: const CircularProgressIndicator(
              strokeWidth: 2,
            ),
          )
        else if (icon != null)
          Icon(
            icon,
            size: getIconSize(),
          ),
        if ((isLoading || icon != null) && label.isNotEmpty)
          const SizedBox(width: 8),
        if (label.isNotEmpty)
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: getForegroundColor(),
                  fontSize: getFontSize(),
                ),
          ),
      ],
    );

    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: buttonStyle,
        child: buttonContent,
      ),
    );
  }
} 