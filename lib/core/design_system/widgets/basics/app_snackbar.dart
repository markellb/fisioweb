import 'package:flutter/material.dart';

enum AppSnackbarVariant {
  info,
  success,
  warning,
  error,
}

enum AppSnackbarSize {
  sm,
  md,
  lg,
}

class AppSnackbar extends StatelessWidget {
  final String message;
  final String? actionLabel;
  final VoidCallback? onActionPressed;
  final Duration duration;
  final AppSnackbarVariant variant;
  final AppSnackbarSize size;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final IconData? icon;
  final Color? iconColor;

  const AppSnackbar({
    super.key,
    required this.message,
    this.actionLabel,
    this.onActionPressed,
    this.duration = const Duration(seconds: 4),
    this.variant = AppSnackbarVariant.info,
    this.size = AppSnackbarSize.md,
    this.backgroundColor,
    this.foregroundColor,
    this.icon,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    IconData getDefaultIcon() {
      switch (variant) {
        case AppSnackbarVariant.info:
          return Icons.info_outline;
        case AppSnackbarVariant.success:
          return Icons.check_circle_outline;
        case AppSnackbarVariant.warning:
          return Icons.warning_amber_outlined;
        case AppSnackbarVariant.error:
          return Icons.error_outline;
      }
    }

    Color getBackgroundColor() {
      if (backgroundColor != null) return backgroundColor!;
      switch (variant) {
        case AppSnackbarVariant.info:
          return colorScheme.surface;
        case AppSnackbarVariant.success:
          return colorScheme.primaryContainer;
        case AppSnackbarVariant.warning:
          return colorScheme.secondaryContainer;
        case AppSnackbarVariant.error:
          return colorScheme.errorContainer;
      }
    }

    Color getForegroundColor() {
      if (foregroundColor != null) return foregroundColor!;
      switch (variant) {
        case AppSnackbarVariant.info:
          return colorScheme.onSurface;
        case AppSnackbarVariant.success:
          return colorScheme.onPrimaryContainer;
        case AppSnackbarVariant.warning:
          return colorScheme.onSecondaryContainer;
        case AppSnackbarVariant.error:
          return colorScheme.onErrorContainer;
      }
    }

    EdgeInsets getContentPadding() {
      switch (size) {
        case AppSnackbarSize.sm:
          return const EdgeInsets.symmetric(horizontal: 12, vertical: 8);
        case AppSnackbarSize.md:
          return const EdgeInsets.symmetric(horizontal: 16, vertical: 12);
        case AppSnackbarSize.lg:
          return const EdgeInsets.symmetric(horizontal: 20, vertical: 16);
      }
    }

    double getIconSize() {
      switch (size) {
        case AppSnackbarSize.sm:
          return 16;
        case AppSnackbarSize.md:
          return 20;
        case AppSnackbarSize.lg:
          return 24;
      }
    }

    TextStyle getTextStyle() {
      final baseStyle = Theme.of(context).textTheme;
      switch (size) {
        case AppSnackbarSize.sm:
          return baseStyle.bodySmall!;
        case AppSnackbarSize.md:
          return baseStyle.bodyMedium!;
        case AppSnackbarSize.lg:
          return baseStyle.bodyLarge!;
      }
    }

    final foregroundColorValue = getForegroundColor();
    final iconToShow = icon ?? getDefaultIcon();

    return SnackBar(
      content: Row(
        children: [
          Icon(
            iconToShow,
            color: iconColor ?? foregroundColorValue,
            size: getIconSize(),
          ),
          SizedBox(width: size == AppSnackbarSize.sm ? 6 : 8),
          Expanded(
            child: Text(
              message,
              style: getTextStyle().copyWith(
                color: foregroundColorValue,
              ),
            ),
          ),
        ],
      ),
      action: actionLabel != null
          ? SnackBarAction(
              label: actionLabel!,
              onPressed: onActionPressed ?? () {},
              textColor: foregroundColorValue,
            )
          : null,
      duration: duration,
      backgroundColor: getBackgroundColor(),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      margin: const EdgeInsets.all(16),
      padding: getContentPadding(),
    );
  }
} 