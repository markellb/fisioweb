import 'package:flutter/material.dart';

enum AppCheckboxSize {
  sm,
  md,
  lg,
}

class AppCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?>? onChanged;
  final AppCheckboxSize size;
  final Color? activeColor;
  final Color? checkColor;
  final Color? focusColor;
  final Color? hoverColor;
  final Color? overlayColor;
  final double? splashRadius;
  final MaterialTapTargetSize? materialTapTargetSize;
  final VisualDensity? visualDensity;
  final FocusNode? focusNode;
  final bool autofocus;

  const AppCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.size = AppCheckboxSize.md,
    this.activeColor,
    this.checkColor,
    this.focusColor,
    this.hoverColor,
    this.overlayColor,
    this.splashRadius,
    this.materialTapTargetSize,
    this.visualDensity,
    this.focusNode,
    this.autofocus = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    double _getSize() {
      switch (size) {
        case AppCheckboxSize.sm:
          return 16;
        case AppCheckboxSize.md:
          return 20;
        case AppCheckboxSize.lg:
          return 24;
      }
    }

    final checkboxSize = _getSize();

    return Transform.scale(
      scale: checkboxSize / 20, // 20 is the default size of the Checkbox widget
      child: Checkbox(
        value: value,
        onChanged: onChanged,
        activeColor: activeColor ?? colorScheme.primary,
        checkColor: checkColor ?? colorScheme.onPrimary,
        focusColor: focusColor ?? colorScheme.primary.withOpacity(0.12),
        hoverColor: hoverColor ?? colorScheme.primary.withOpacity(0.08),
        overlayColor: overlayColor != null
            ? MaterialStateProperty.all(overlayColor)
            : MaterialStateProperty.resolveWith((states) {
                if (states.contains(MaterialState.pressed)) {
                  return colorScheme.primary.withOpacity(0.12);
                }
                if (states.contains(MaterialState.hovered)) {
                  return colorScheme.primary.withOpacity(0.08);
                }
                if (states.contains(MaterialState.focused)) {
                  return colorScheme.primary.withOpacity(0.12);
                }
                return null;
              }),
        splashRadius: splashRadius,
        materialTapTargetSize: materialTapTargetSize,
        visualDensity: visualDensity,
        focusNode: focusNode,
        autofocus: autofocus,
      ),
    );
  }
} 