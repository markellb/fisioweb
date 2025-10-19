import 'package:flutter/material.dart';

enum AppProgressIndicatorVariant {
  primary,
  secondary,
  surface,
  error,
}

enum AppProgressIndicatorSize {
  sm,
  md,
  lg,
}

enum AppProgressIndicatorType {
  circular,
  linear,
}

class AppProgressIndicator extends StatelessWidget {
  final double? value;
  final Color? color;
  final Color? backgroundColor;
  final AppProgressIndicatorVariant variant;
  final AppProgressIndicatorSize size;
  final AppProgressIndicatorType type;

  const AppProgressIndicator({
    super.key,
    this.value,
    this.color,
    this.backgroundColor,
    this.variant = AppProgressIndicatorVariant.primary,
    this.size = AppProgressIndicatorSize.md,
    this.type = AppProgressIndicatorType.circular,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    Color getColor() {
      if (color != null) return color!;
      switch (variant) {
        case AppProgressIndicatorVariant.primary:
          return colorScheme.primary;
        case AppProgressIndicatorVariant.secondary:
          return colorScheme.secondary;
        case AppProgressIndicatorVariant.surface:
          return colorScheme.surface;
        case AppProgressIndicatorVariant.error:
          return colorScheme.error;
      }
    }

    double getStrokeWidth() {
      switch (size) {
        case AppProgressIndicatorSize.sm:
          return 2.0;
        case AppProgressIndicatorSize.md:
          return 4.0;
        case AppProgressIndicatorSize.lg:
          return 6.0;
      }
    }

    if (type == AppProgressIndicatorType.circular) {
      return CircularProgressIndicator(
        value: value,
        color: getColor(),
        backgroundColor: backgroundColor ?? colorScheme.surfaceVariant,
        strokeWidth: getStrokeWidth(),
      );
    }

    return LinearProgressIndicator(
      value: value,
      color: getColor(),
      backgroundColor: backgroundColor ?? colorScheme.surfaceVariant,
      minHeight: getStrokeWidth(),
    );
  }
} 