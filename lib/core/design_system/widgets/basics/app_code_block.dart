import 'package:flutter/material.dart';

class AppCodeBlock extends StatelessWidget {
  final String code;
  final String? language;
  final bool showCopyButton;
  final VoidCallback? onCopy;
  final Color? backgroundColor;
  final Color? textColor;

  const AppCodeBlock({
    super.key,
    required this.code,
    this.language,
    this.showCopyButton = true,
    this.onCopy,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final defaultBackgroundColor = theme.colorScheme.surfaceVariant;
    final defaultTextColor = theme.colorScheme.onSurfaceVariant;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor ?? defaultBackgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (language != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                language!,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: textColor ?? defaultTextColor.withOpacity(0.7),
                ),
              ),
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SelectableText(
                  code,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: textColor ?? defaultTextColor,
                    fontFamily: 'monospace',
                  ),
                ),
              ),
              if (showCopyButton)
                IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: () {
                    onCopy?.call();
                  },
                  tooltip: 'Copy to clipboard',
                ),
            ],
          ),
        ],
      ),
    );
  }
} 