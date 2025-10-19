import 'package:flutter/material.dart';
import '../../spacing/app_spacing.dart';

enum AppIconButtonVariant {
  standard,
  filled,
  tonal,
  outlined,
  circular,
}

enum AppIconButtonSize {
  sm,
  md,
  lg,
}

class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? iconColor;
  final Color? backgroundColor;
  final EdgeInsets? padding;
  final bool isEnabled;
  final bool isSelected;
  final AppIconButtonVariant variant;
  final AppIconButtonSize size;
  final double? borderWidth;
  final Color? borderColor;

  const AppIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.iconColor,
    this.backgroundColor,
    this.padding,
    this.isEnabled = true,
    this.isSelected = false,
    this.variant = AppIconButtonVariant.standard,
    this.size = AppIconButtonSize.md,
    this.borderWidth,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    Color getBackgroundColor() {
      if (!isEnabled) {
        return colorScheme.surfaceVariant;
      }
      if (isSelected) {
        return switch (variant) {
          AppIconButtonVariant.filled => colorScheme.primary,
          AppIconButtonVariant.tonal => colorScheme.primaryContainer,
          AppIconButtonVariant.outlined => colorScheme.primary.withOpacity(0.1),
          AppIconButtonVariant.standard => colorScheme.primary.withOpacity(0.1),
          AppIconButtonVariant.circular => colorScheme.primary.withOpacity(0.1),
        };
      }
      return switch (variant) {
        AppIconButtonVariant.filled => colorScheme.primary,
        AppIconButtonVariant.tonal => colorScheme.primaryContainer.withOpacity(0.5),
        AppIconButtonVariant.outlined => Colors.transparent,
        AppIconButtonVariant.standard => Colors.transparent,
        AppIconButtonVariant.circular => Colors.transparent,
      };
    }

    Color getForegroundColor() {
      if (!isEnabled) {
        return colorScheme.onSurfaceVariant;
      }
      if (isSelected) {
        return switch (variant) {
          AppIconButtonVariant.filled => colorScheme.onPrimary,
          AppIconButtonVariant.tonal => colorScheme.onPrimaryContainer,
          AppIconButtonVariant.outlined => colorScheme.primary,
          AppIconButtonVariant.standard => colorScheme.primary,
          AppIconButtonVariant.circular => colorScheme.primary,
        };
      }
      return switch (variant) {
        AppIconButtonVariant.filled => colorScheme.onPrimary,
        AppIconButtonVariant.tonal => colorScheme.onPrimaryContainer,
        AppIconButtonVariant.outlined => colorScheme.primary,
        AppIconButtonVariant.standard => colorScheme.primary,
        AppIconButtonVariant.circular => colorScheme.primary,
      };
    }

    double getIconSize() {
      switch (size) {
        case AppIconButtonSize.sm:
          return AppSpacing.iconSizeSm;
        case AppIconButtonSize.md:
          return AppSpacing.iconSizeMd;
        case AppIconButtonSize.lg:
          return AppSpacing.iconSizeLg;
      }
    }

    EdgeInsets getPadding() {
      switch (size) {
        case AppIconButtonSize.sm:
          return const EdgeInsets.all(4);
        case AppIconButtonSize.md:
          return const EdgeInsets.all(12);
        case AppIconButtonSize.lg:
          return const EdgeInsets.all(16);
      }
    }

    final backgroundColor = this.backgroundColor ?? getBackgroundColor();
    final foregroundColor = iconColor ?? getForegroundColor();
    final iconSize = getIconSize();
    final padding = this.padding ?? getPadding();

    if (onPressed == null) {
      return Container(
        padding: padding,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: variant == AppIconButtonVariant.circular
              ? BorderRadius.circular(iconSize + padding.horizontal)
              : BorderRadius.circular(AppSpacing.borderRadiusMd),
          border: Border.all(
            color: borderColor ?? (isEnabled ? colorScheme.primary : colorScheme.outline),
            width: borderWidth ?? (variant == AppIconButtonVariant.outlined ? 1 : 0),
          ),
          boxShadow: variant == AppIconButtonVariant.filled
              ? [
                  BoxShadow(
                    color: colorScheme.shadow,
                    blurRadius: 1,
                    offset: const Offset(0, 1),
                  ),
                ]
              : null,
        ),
        child: Icon(
          icon,
          size: iconSize,
          color: foregroundColor,
        ),
      );
    }

    if (size == AppIconButtonSize.sm) {
      return Material(
        color: backgroundColor,
        borderRadius: variant == AppIconButtonVariant.circular
            ? BorderRadius.circular(iconSize + padding.horizontal)
            : BorderRadius.circular(AppSpacing.borderRadiusMd),
        child: InkWell(
          onTap: isEnabled ? onPressed : null,
          borderRadius: variant == AppIconButtonVariant.circular
              ? BorderRadius.circular(iconSize + padding.horizontal)
              : BorderRadius.circular(AppSpacing.borderRadiusMd),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              border: Border.all(
                color: borderColor ?? (isEnabled ? colorScheme.primary : colorScheme.outline),
                width: borderWidth ?? (variant == AppIconButtonVariant.outlined ? 1 : 0),
              ),
              borderRadius: variant == AppIconButtonVariant.circular
                  ? BorderRadius.circular(iconSize + padding.horizontal)
                  : BorderRadius.circular(AppSpacing.borderRadiusMd),
            ),
            child: Icon(
              icon,
              size: iconSize,
              color: foregroundColor,
            ),
          ),
        ),
      );
    }

    return IconButton(
      icon: Icon(icon),
      onPressed: isEnabled ? onPressed : null,
      iconSize: iconSize,
      color: foregroundColor,
      style: IconButton.styleFrom(
        backgroundColor: backgroundColor,
        padding: padding,
        shape: variant == AppIconButtonVariant.circular
            ? CircleBorder(
                side: BorderSide(
                  color: borderColor ?? (isEnabled ? colorScheme.primary : colorScheme.outline),
                  width: borderWidth ?? (variant == AppIconButtonVariant.outlined ? 1 : 0),
                ),
              )
            : RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.borderRadiusMd),
                side: BorderSide(
                  color: borderColor ?? (isEnabled ? colorScheme.primary : colorScheme.outline),
                  width: borderWidth ?? (variant == AppIconButtonVariant.outlined ? 1 : 0),
                ),
              ),
        elevation: variant == AppIconButtonVariant.filled ? 1 : 0,
        shadowColor: colorScheme.shadow,
      ),
    );
  }
} 