import 'package:flutter/material.dart';
import '../../spacing/app_spacing.dart';
import 'app_button.dart';

/// Dialog variants that define the visual style of the dialog
enum AppDialogVariant {
  /// Standard dialog with title and content
  standard,
  /// Alert dialog with icon and message
  alert,
  /// Confirmation dialog with two buttons
  confirmation,
  /// Full screen dialog
  fullscreen,
}

/// A customizable dialog widget that supports multiple variants and states.
/// 
/// This widget provides a consistent dialog design across the application with
/// support for different visual styles and interactive states.
class AppDialog extends StatelessWidget {
  /// Creates a new [AppDialog] widget
  const AppDialog({
    super.key,
    this.title,
    this.content,
    this.message,
    this.icon,
    this.iconColor,
    this.primaryButtonText,
    this.onPrimaryAction,
    this.secondaryButtonText,
    this.onSecondaryAction,
    this.variant = AppDialogVariant.standard,
    this.isDismissible = true,
    this.showCloseButton = true,
    this.maxWidth,
    this.maxHeight,
  });
  /// The title of the dialog
  final String? title;
  
  /// The content of the dialog
  final Widget? content;
  
  /// The message to display in alert dialogs
  final String? message;
  
  /// The icon to display in alert dialogs
  final IconData? icon;
  
  /// The color of the icon in alert dialogs
  final Color? iconColor;
  
  /// The text of the primary action button
  final String? primaryButtonText;
  
  /// The callback for the primary action button
  final VoidCallback? onPrimaryAction;
  
  /// The text of the secondary action button
  final String? secondaryButtonText;
  
  /// The callback for the secondary action button
  final VoidCallback? onSecondaryAction;
  
  /// The visual style variant of the dialog
  final AppDialogVariant variant;
  
  /// Whether the dialog can be dismissed by tapping outside
  final bool isDismissible;
  
  /// Whether to show a close button
  final bool showCloseButton;
  
  /// The maximum width of the dialog
  final double? maxWidth;
  
  /// The maximum height of the dialog
  final double? maxHeight;

  /// Shows the dialog using the provided context
  static Future<T?> show<T>({
    required final BuildContext context,
    required final AppDialog dialog,
  }) => showDialog<T>(
      context: context,
      barrierDismissible: dialog.isDismissible,
      builder: (final context) => dialog,
    );

  @override
  Widget build(final BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    switch (variant) {
      case AppDialogVariant.standard:
        return _buildStandardDialog(context);
      case AppDialogVariant.alert:
        return _buildAlertDialog(context);
      case AppDialogVariant.confirmation:
        return _buildConfirmationDialog(context);
      case AppDialogVariant.fullscreen:
        return _buildFullscreenDialog(context);
    }
  }

  /// Builds a standard dialog with title and content
  Widget _buildStandardDialog(final BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Dialog(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxWidth ?? 400,
          maxHeight: maxHeight ?? 600,
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (title != null) ...[
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title!,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: colorScheme.onSurface,
                            ),
                      ),
                    ),
                    if (showCloseButton)
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              if (content != null) ...[
                content!,
                const SizedBox(height: AppSpacing.md),
              ],
              if (primaryButtonText != null || secondaryButtonText != null) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (secondaryButtonText != null)
                      AppButton(
                        label: secondaryButtonText!,
                        variant: AppButtonVariant.text,
                        onPressed: () {
                          onSecondaryAction?.call();
                          Navigator.of(context).pop();
                        },
                      ),
                    if (primaryButtonText != null) ...[
                      const SizedBox(width: AppSpacing.sm),
                      AppButton(
                        label: primaryButtonText!,
                        onPressed: () {
                          onPrimaryAction?.call();
                          Navigator.of(context).pop();
                        },
                      ),
                    ],
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Builds an alert dialog with icon and message
  Widget _buildAlertDialog(final BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AlertDialog(
      title: Row(
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: AppSpacing.iconSizeXl,
              color: iconColor ?? colorScheme.primary,
            ),
            const SizedBox(width: 8),
          ],
          Text(
            title ?? '',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: colorScheme.onSurface,
                ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (message != null)
            Text(
              message!,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
            ),
        ],
      ),
      actions: [
        if (secondaryButtonText != null)
          AppButton(
            label: secondaryButtonText!,
            variant: AppButtonVariant.text,
            onPressed: () {
              onSecondaryAction?.call();
              Navigator.of(context).pop();
            },
          ),
        if (primaryButtonText != null)
          AppButton(
            label: primaryButtonText!,
            onPressed: () {
              onPrimaryAction?.call();
              Navigator.of(context).pop();
            },
          ),
      ],
    );
  }

  /// Builds a confirmation dialog with two buttons
  Widget _buildConfirmationDialog(final BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AlertDialog(
      title: Row(
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: AppSpacing.iconSizeXl,
              color: iconColor ?? colorScheme.primary,
            ),
            const SizedBox(width: 8),
          ],
          Text(
            title ?? '',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: colorScheme.onSurface,
                ),
          ),
        ],
      ),
      content: content ?? (message != null ? Text(message!) : null),
      actions: [
        if (secondaryButtonText != null)
          AppButton(
            label: secondaryButtonText!,
            variant: AppButtonVariant.text,
            onPressed: () {
              onSecondaryAction?.call();
              Navigator.of(context).pop();
            },
          ),
        if (primaryButtonText != null)
          AppButton(
            label: primaryButtonText!,
            onPressed: () {
              onPrimaryAction?.call();
              Navigator.of(context).pop();
            },
          ),
      ],
    );
  }

  /// Builds a fullscreen dialog
  Widget _buildFullscreenDialog(final BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Dialog.fullscreen(
      child: Scaffold(
        appBar: AppBar(
          title: title != null ? Text(title!) : null,
          actions: [
            if (showCloseButton)
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
          ],
        ),
        body: content,
        bottomNavigationBar: primaryButtonText != null || secondaryButtonText != null
            ? SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (secondaryButtonText != null)
                        AppButton(
                          label: secondaryButtonText!,
                          variant: AppButtonVariant.text,
                          onPressed: () {
                            onSecondaryAction?.call();
                            Navigator.of(context).pop();
                          },
                        ),
                      if (primaryButtonText != null) ...[
                        const SizedBox(width: AppSpacing.sm),
                        AppButton(
                          label: primaryButtonText!,
                          onPressed: () {
                            onPrimaryAction?.call();
                            Navigator.of(context).pop();
                          },
                        ),
                      ],
                    ],
                  ),
                ),
              )
            : null,
      ),
    );
  }
} 