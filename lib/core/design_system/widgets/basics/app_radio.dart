import 'package:flutter/material.dart';

enum AppRadioVariant {
  primary,
  secondary,
  surface,
  error,
}

enum AppRadioSize {
  sm,
  md,
  lg,
}

class AppRadio<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final AppRadioVariant variant;
  final AppRadioSize size;
  final Color? activeColor;
  final Color? focusColor;
  final Color? hoverColor;
  final Color? overlayColor;
  final MaterialTapTargetSize? materialTapTargetSize;
  final FocusNode? focusNode;
  final bool autofocus;

  const AppRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.variant = AppRadioVariant.primary,
    this.size = AppRadioSize.md,
    this.activeColor,
    this.focusColor,
    this.hoverColor,
    this.overlayColor,
    this.materialTapTargetSize,
    this.focusNode,
    this.autofocus = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    Color getActiveColor() {
      if (activeColor != null) return activeColor!;
      switch (variant) {
        case AppRadioVariant.primary:
          return colorScheme.primary;
        case AppRadioVariant.secondary:
          return colorScheme.secondary;
        case AppRadioVariant.surface:
          return colorScheme.surface;
        case AppRadioVariant.error:
          return colorScheme.error;
      }
    }

    double getSplashRadius() {
      switch (size) {
        case AppRadioSize.sm:
          return 20.0;
        case AppRadioSize.md:
          return 24.0;
        case AppRadioSize.lg:
          return 28.0;
      }
    }

    VisualDensity getVisualDensity() {
      switch (size) {
        case AppRadioSize.sm:
          return VisualDensity.compact;
        case AppRadioSize.md:
          return VisualDensity.standard;
        case AppRadioSize.lg:
          return VisualDensity.comfortable;
      }
    }

    final activeColorValue = getActiveColor();

    return Radio<T>(
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
      activeColor: activeColorValue,
      focusColor: focusColor ?? activeColorValue.withOpacity(0.12),
      hoverColor: hoverColor ?? activeColorValue.withOpacity(0.08),
      overlayColor: overlayColor != null
          ? MaterialStateProperty.all(overlayColor)
          : MaterialStateProperty.resolveWith((states) {
              if (states.contains(MaterialState.pressed)) {
                return activeColorValue.withOpacity(0.12);
              }
              if (states.contains(MaterialState.hovered)) {
                return activeColorValue.withOpacity(0.08);
              }
              if (states.contains(MaterialState.focused)) {
                return activeColorValue.withOpacity(0.12);
              }
              return null;
            }),
      splashRadius: getSplashRadius(),
      materialTapTargetSize: materialTapTargetSize,
      visualDensity: getVisualDensity(),
      focusNode: focusNode,
      autofocus: autofocus,
    );
  }
} 