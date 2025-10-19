import 'package:flutter/material.dart';
import 'app_card.dart';
import '../../spacing/app_spacing.dart';

/// List variants that define the visual style of the list
enum AppListVariant {
  /// List with dividers between items
  divided,
  /// List with cards for each item
  card,
  /// List with no visual separation between items
  plain,
}

/// A customizable list widget that supports multiple variants and states.
/// 
/// This widget provides a consistent list design across the application with
/// support for different visual styles and interactive states.
class AppList extends StatelessWidget {
  /// The list of items to display
  final List<Widget> items;
  
  /// The visual style variant of the list
  final AppListVariant variant;
  
  /// The padding around the list
  final EdgeInsetsGeometry? padding;
  
  /// The spacing between items
  final double? spacing;
  
  /// Whether to show a loading indicator at the bottom
  final bool isLoading;
  
  /// Whether to show an empty state message
  final bool isEmpty;
  
  /// The message to display when the list is empty
  final String? emptyMessage;
  
  /// The widget to display when the list is empty
  final Widget? emptyWidget;
  
  /// The widget to display at the end of the list
  final Widget? footer;
  
  /// The widget to display at the beginning of the list
  final Widget? header;

  /// Creates a new [AppList] widget
  const AppList({
    super.key,
    required this.items,
    this.variant = AppListVariant.divided,
    this.padding,
    this.spacing,
    this.isLoading = false,
    this.isEmpty = false,
    this.emptyMessage,
    this.emptyWidget,
    this.footer,
    this.header,
  });

  @override
  Widget build(BuildContext context) {
    if (isEmpty) {
      return _buildEmptyState(context);
    }

    return SingleChildScrollView(
      child: Padding(
        padding: padding ?? EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (header != null) ...[
              header!,
              SizedBox(height: spacing ?? AppSpacing.md),
            ],
            ..._buildItems(context),
            if (footer != null) ...[
              SizedBox(height: spacing ?? AppSpacing.md),
              footer!,
            ],
            if (isLoading) ...[
              SizedBox(height: spacing ?? AppSpacing.md),
              const Center(
                child: CircularProgressIndicator(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Builds the list items based on the current variant
  List<Widget> _buildItems(BuildContext context) {
    if (items.isEmpty) return [];

    final List<Widget> result = [];
    final double itemSpacing = spacing ?? AppSpacing.md;
    final colorScheme = Theme.of(context).colorScheme;

    for (var i = 0; i < items.length; i++) {
      final item = items[i];
      final isLast = i == items.length - 1;

      switch (variant) {
        case AppListVariant.divided:
          result.add(item);
          if (!isLast) {
            result.add(Divider(
              height: itemSpacing,
              thickness: AppSpacing.dividerThickness,
              color: colorScheme.outlineVariant,
            ));
          }
          break;
        case AppListVariant.card:
          result.add(AppCard(
            child: item,
            variant: AppCardVariant.elevated,
          ));
          if (!isLast) {
            result.add(SizedBox(height: itemSpacing));
          }
          break;
        case AppListVariant.plain:
          result.add(item);
          if (!isLast) {
            result.add(SizedBox(height: itemSpacing));
          }
          break;
      }
    }

    return result;
  }

  /// Builds the empty state widget
  Widget _buildEmptyState(BuildContext context) {
    if (emptyWidget != null) return emptyWidget!;

    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inbox_outlined,
            size: AppSpacing.iconSizeXl,
            color: colorScheme.onSurfaceVariant,
          ),
          SizedBox(height: AppSpacing.md),
          Text(
            emptyMessage ?? 'No items found',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
} 