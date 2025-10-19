import 'package:flutter/material.dart';

enum ConsoleMessageType {
  info,
  success,
  warning,
  error,
  command,
  response,
}

class ConsoleMessage {
  final String message;
  final ConsoleMessageType type;
  final DateTime timestamp;

  ConsoleMessage({
    required this.message,
    required this.type,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}

class AppConsole extends StatelessWidget {
  final List<ConsoleMessage> messages;
  final bool showTimestamps;
  final VoidCallback? onClear;
  final ScrollController? scrollController;

  const AppConsole({
    super.key,
    required this.messages,
    this.showTimestamps = true,
    this.onClear,
    this.scrollController,
  });

  Color _getMessageColor(ConsoleMessageType type, ThemeData theme) {
    switch (type) {
      case ConsoleMessageType.info:
        return theme.colorScheme.primary;
      case ConsoleMessageType.success:
        return theme.colorScheme.tertiary;
      case ConsoleMessageType.warning:
        return theme.colorScheme.error;
      case ConsoleMessageType.error:
        return theme.colorScheme.error;
      case ConsoleMessageType.command:
        return theme.colorScheme.secondary;
      case ConsoleMessageType.response:
        return theme.colorScheme.onSurface;
    }
  }

  String _getMessagePrefix(ConsoleMessageType type) {
    switch (type) {
      case ConsoleMessageType.info:
        return 'INFO';
      case ConsoleMessageType.success:
        return 'SUCCESS';
      case ConsoleMessageType.warning:
        return 'WARNING';
      case ConsoleMessageType.error:
        return 'ERROR';
      case ConsoleMessageType.command:
        return '> ';
      case ConsoleMessageType.response:
        return '< ';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: theme.colorScheme.outline.withOpacity(0.5),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Console',
                  style: theme.textTheme.titleMedium,
                ),
                if (onClear != null)
                  IconButton(
                    icon: const Icon(Icons.clear_all),
                    onPressed: onClear,
                    tooltip: 'Clear console',
                  ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(8),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];
                final color = _getMessageColor(message.type, theme);
                final prefix = _getMessagePrefix(message.type);

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (showTimestamps)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Text(
                            '${message.timestamp.hour.toString().padLeft(2, '0')}:${message.timestamp.minute.toString().padLeft(2, '0')}:${message.timestamp.second.toString().padLeft(2, '0')}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface.withOpacity(0.7),
                            ),
                          ),
                        ),
                      Text(
                        prefix,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: SelectableText(
                          message.message,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: color,
                            fontFamily: 'monospace',
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
} 