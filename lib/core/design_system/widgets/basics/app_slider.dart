import 'package:flutter/material.dart';

enum AppSliderVariant {
  primary,
  secondary,
  surface,
  error,
}

enum AppSliderSize {
  sm,
  md,
  lg,
}

class AppSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final ValueChanged<double>? onChangeEnd;
  final ValueChanged<double>? onChangeStart;
  final double min;
  final double max;
  final int? divisions;
  final String? label;
  final AppSliderVariant variant;
  final AppSliderSize size;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? thumbColor;
  final Color? overlayColor;
  final bool enabled;

  const AppSlider({
    super.key,
    required this.value,
    this.onChanged,
    this.onChangeEnd,
    this.onChangeStart,
    this.min = 0.0,
    this.max = 1.0,
    this.divisions,
    this.label,
    this.variant = AppSliderVariant.primary,
    this.size = AppSliderSize.md,
    this.activeColor,
    this.inactiveColor,
    this.thumbColor,
    this.overlayColor,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    Color getActiveColor() {
      if (activeColor != null) return activeColor!;
      switch (variant) {
        case AppSliderVariant.primary:
          return colorScheme.primary;
        case AppSliderVariant.secondary:
          return colorScheme.secondary;
        case AppSliderVariant.surface:
          return colorScheme.surface;
        case AppSliderVariant.error:
          return colorScheme.error;
      }
    }

    Color getThumbColor() {
      if (thumbColor != null) return thumbColor!;
      return getActiveColor();
    }

    double getTrackHeight() {
      switch (size) {
        case AppSliderSize.sm:
          return 2.0;
        case AppSliderSize.md:
          return 4.0;
        case AppSliderSize.lg:
          return 6.0;
      }
    }

    double getOverlayRadius() {
      switch (size) {
        case AppSliderSize.sm:
          return 24.0;
        case AppSliderSize.md:
          return 28.0;
        case AppSliderSize.lg:
          return 32.0;
      }
    }

    final activeColorValue = getActiveColor();
    final thumbColorValue = getThumbColor();

    return SliderTheme(
      data: SliderThemeData(
        trackHeight: getTrackHeight(),
        overlayShape: RoundSliderOverlayShape(overlayRadius: getOverlayRadius()),
        thumbShape: RoundSliderThumbShape(
          enabledThumbRadius: getTrackHeight() * 2,
          disabledThumbRadius: getTrackHeight() * 2,
        ),
      ),
      child: Slider(
        value: value,
        onChanged: enabled ? onChanged : null,
        onChangeEnd: enabled ? onChangeEnd : null,
        onChangeStart: enabled ? onChangeStart : null,
        min: min,
        max: max,
        divisions: divisions,
        label: label,
        activeColor: activeColorValue,
        inactiveColor: inactiveColor ?? colorScheme.surfaceVariant,
        thumbColor: thumbColorValue,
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
      ),
    );
  }
} 