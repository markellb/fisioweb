import 'package:flutter/material.dart';

enum AppSwitchVariant {
  primary,
  secondary,
  surface,
  error,
}

enum AppSwitchSize {
  sm,
  md,
  lg,
}

class AppSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final AppSwitchVariant variant;
  final AppSwitchSize size;
  final Color? activeColor;
  final Color? activeTrackColor;
  final Color? inactiveTrackColor;

  const AppSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.variant = AppSwitchVariant.primary,
    this.size = AppSwitchSize.md,
    this.activeColor,
    this.activeTrackColor,
    this.inactiveTrackColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    Color getActiveColor() {
      if (activeColor != null) return activeColor!;
      switch (variant) {
        case AppSwitchVariant.primary:
          return colorScheme.primary;
        case AppSwitchVariant.secondary:
          return colorScheme.secondary;
        case AppSwitchVariant.surface:
          return colorScheme.surface;
        case AppSwitchVariant.error:
          return colorScheme.error;
      }
    }

    Color getActiveTrackColor() {
      if (activeTrackColor != null) return activeTrackColor!;
      switch (variant) {
        case AppSwitchVariant.primary:
          return colorScheme.primaryContainer;
        case AppSwitchVariant.secondary:
          return colorScheme.secondaryContainer;
        case AppSwitchVariant.surface:
          return colorScheme.surfaceVariant;
        case AppSwitchVariant.error:
          return colorScheme.errorContainer;
      }
    }

    double getScale() {
      switch (size) {
        case AppSwitchSize.sm:
          return 0.8;
        case AppSwitchSize.md:
          return 1.0;
        case AppSwitchSize.lg:
          return 1.2;
      }
    }

    final scale = getScale();

    return Transform.scale(
      scale: scale,
      child: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: getActiveColor(),
        activeTrackColor: getActiveTrackColor(),
        inactiveTrackColor: inactiveTrackColor ?? colorScheme.surfaceVariant,
      ),
    );
  }
} 