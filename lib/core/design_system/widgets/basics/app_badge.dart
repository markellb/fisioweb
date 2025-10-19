import 'package:flutter/material.dart';

enum AppBadgeVariant {
  filled,
  outlined,
  elevated,
}

enum AppBadgeSize {
  sm,
  md,
  lg,
}

class AppBadge extends StatelessWidget {
  final String label;
  final IconData? icon;
  final AppBadgeVariant variant;
  final AppBadgeSize size;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final EdgeInsets? padding;

  const AppBadge({
    super.key,
    required this.label,
    this.icon,
    this.variant = AppBadgeVariant.filled,
    this.size = AppBadgeSize.md,
    this.backgroundColor,
    this.foregroundColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    Color _getBackgroundColor() {
      if (backgroundColor != null) return backgroundColor!;
      
      switch (variant) {
        case AppBadgeVariant.filled:
          return colorScheme.primaryContainer;
        case AppBadgeVariant.outlined:
          return Colors.transparent;
        case AppBadgeVariant.elevated:
          return colorScheme.surface;
      }
    }

    Color _getForegroundColor() {
      if (foregroundColor != null) return foregroundColor!;
      
      switch (variant) {
        case AppBadgeVariant.filled:
          return colorScheme.onPrimaryContainer;
        case AppBadgeVariant.outlined:
          return colorScheme.primary;
        case AppBadgeVariant.elevated:
          return colorScheme.onSurface;
      }
    }

    double _getFontSize() {
      switch (size) {
        case AppBadgeSize.sm:
          return 10;
        case AppBadgeSize.md:
          return 12;
        case AppBadgeSize.lg:
          return 14;
      }
    }

    EdgeInsets _getPadding() {
      if (padding != null) return padding!;
      
      switch (size) {
        case AppBadgeSize.sm:
          return const EdgeInsets.symmetric(horizontal: 6, vertical: 2);
        case AppBadgeSize.md:
          return const EdgeInsets.symmetric(horizontal: 8, vertical: 4);
        case AppBadgeSize.lg:
          return const EdgeInsets.symmetric(horizontal: 12, vertical: 6);
      }
    }

    final bgColor = _getBackgroundColor();
    final fgColor = _getForegroundColor();
    final fontSize = _getFontSize();
    final contentPadding = _getPadding();

    return Container(
      padding: contentPadding,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: variant == AppBadgeVariant.outlined
            ? Border.all(color: colorScheme.primary)
            : null,
        boxShadow: variant == AppBadgeVariant.elevated
            ? [
                BoxShadow(
                  color: colorScheme.shadow.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: fontSize + 2,
              color: fgColor,
            ),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: fgColor,
                  fontSize: fontSize,
                ),
          ),
        ],
      ),
    );
  }
} 