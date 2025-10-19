import 'package:flutter/material.dart';
import '../../spacing/app_spacing.dart';

/// Avatar variants that define the visual style of the avatar
enum AppAvatarVariant {
  /// Circular avatar
  circular,
  /// Rounded square avatar
  rounded,
  /// Square avatar
  square,
}

/// Avatar sizes that define the dimensions of the avatar
enum AppAvatarSize {
  /// Extra small avatar (24dp)
  xs,
  /// Small avatar (32dp)
  sm,
  /// Medium avatar (40dp)
  md,
  /// Large avatar (48dp)
  lg,
  /// Extra large avatar (56dp)
  xl,
  /// Extra extra large avatar (64dp)
  xxl,
}

/// Badge sizes that define the dimensions of the badge
enum AppAvatarBadgeSize {
  /// Extra small badge (8dp)
  xs,
  /// Small badge (12dp)
  sm,
  /// Medium badge (16dp)
  md,
  /// Large badge (20dp)
  lg,
  /// Extra large badge (24dp)
  xl,
  /// Extra extra large badge (32dp)
  xxl,
}

/// A customizable avatar widget that supports multiple variants and states.
/// 
/// This widget provides a consistent avatar design across the application with
/// support for different visual styles and sizes.
class AppAvatar extends StatelessWidget {
  /// The image URL to display in the avatar
  final String? imageUrl;
  
  /// The asset image path to display in the avatar
  final String? assetImage;
  
  /// The text to display when no image is provided
  final String? initials;
  
  /// The icon to display when no image or text is provided
  final IconData? icon;
  
  /// The color of the avatar background
  final Color? backgroundColor;
  
  /// The color of the avatar text or icon
  final Color? foregroundColor;
  
  /// The visual style variant of the avatar
  final AppAvatarVariant variant;
  
  /// The size of the avatar
  final AppAvatarSize size;
  
  /// Whether to show a border around the avatar
  final bool showBorder;
  
  /// The color of the border
  final Color? borderColor;
  
  /// The width of the border
  final double borderWidth;
  
  /// Whether to show a badge on the avatar
  final bool showBadge;
  
  /// The color of the badge
  final Color? badgeColor;
  
  /// The position of the badge
  final Alignment badgeAlignment;
  
  /// The badge to display on the avatar
  final Widget? badge;
  
  /// The size of the badge
  final AppAvatarBadgeSize badgeSize;

  /// Creates a new [AppAvatar] widget
  const AppAvatar({
    super.key,
    this.imageUrl,
    this.assetImage,
    this.initials,
    this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.variant = AppAvatarVariant.circular,
    this.size = AppAvatarSize.md,
    this.showBorder = false,
    this.borderColor,
    this.borderWidth = 2.0,
    this.showBadge = false,
    this.badgeColor,
    this.badgeAlignment = Alignment.bottomRight,
    this.badge,
    this.badgeSize = AppAvatarBadgeSize.md,
  }) : assert(
          imageUrl != null || assetImage != null || initials != null || icon != null,
          'Either imageUrl, assetImage, initials, or icon must be provided',
        );

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final effectiveBackgroundColor = backgroundColor ?? colorScheme.primaryContainer;
    final effectiveForegroundColor = foregroundColor ?? colorScheme.onPrimaryContainer;
    final effectiveBorderColor = borderColor ?? colorScheme.surface;
    final effectiveBadgeColor = badgeColor ?? colorScheme.primary;

    Widget avatarContent = Container(
      width: _getSize(),
      height: _getSize(),
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        shape: variant == AppAvatarVariant.circular
            ? BoxShape.circle
            : BoxShape.rectangle,
        borderRadius: variant == AppAvatarVariant.rounded
            ? BorderRadius.circular(AppSpacing.borderRadiusMd)
            : null,
        border: showBorder
            ? Border.all(
                color: effectiveBorderColor,
                width: borderWidth,
              )
            : null,
      ),
      child: _buildContent(context, effectiveForegroundColor),
    );

    if (showBadge) {
      final badgeContainerSize = _getBadgeSize();

      avatarContent = Stack(
        children: [
          avatarContent,
          Positioned.fill(
            child: Align(
              alignment: badgeAlignment,
              child: Container(
                width: badgeContainerSize,
                height: badgeContainerSize,
                decoration: BoxDecoration(
                  color: effectiveBadgeColor,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: colorScheme.surface,
                    width: borderWidth,
                  ),
                ),
                child: badge != null
                    ? Center(
                        child: SizedBox(
                          width: badgeContainerSize * 0.8,
                          height: badgeContainerSize * 0.8,
                          child: FittedBox(
                            fit: BoxFit.contain,
                            child: badge!,
                          ),
                        ),
                      )
                    : Icon(
                        Icons.check,
                        size: badgeContainerSize * 0.6,
                        color: colorScheme.onPrimary,
                      ),
              ),
            ),
          ),
        ],
      );
    }

    return avatarContent;
  }

  /// Builds the content of the avatar based on the available data
  Widget _buildContent(BuildContext context, Color foregroundColor) {
    if (imageUrl != null) {
      return ClipRRect(
        borderRadius: _getBorderRadius(),
        child: Image.network(
          imageUrl!,
          width: _getSize(),
          height: _getSize(),
          fit: BoxFit.cover,
        ),
      );
    }

    if (assetImage != null) {
      return ClipRRect(
        borderRadius: _getBorderRadius(),
        child: Image.asset(
          assetImage!,
          width: _getSize(),
          height: _getSize(),
          fit: BoxFit.cover,
        ),
      );
    }

    if (initials != null) {
      return Center(
        child: Text(
          initials!,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: foregroundColor,
              ),
        ),
      );
    }

    if (icon != null) {
      return Center(
        child: Icon(
          icon,
          color: foregroundColor,
          size: _getIconSize(),
        ),
      );
    }

    return const SizedBox.shrink();
  }

  /// Returns the size of the avatar based on the current size variant
  double _getSize() {
    return switch (size) {
      AppAvatarSize.xs => AppSpacing.iconSizeXl,
      AppAvatarSize.sm => AppSpacing.iconSizeXl * 1.5,
      AppAvatarSize.md => AppSpacing.iconSizeXl * 2,
      AppAvatarSize.lg => AppSpacing.iconSizeXl * 2.5,
      AppAvatarSize.xl => AppSpacing.iconSizeXl * 3,
      AppAvatarSize.xxl => AppSpacing.iconSizeXl * 4,
    };
  }

  /// Returns the size of the badge based on the current size variant
  double _getBadgeSize() {
    return switch (badgeSize) {
      AppAvatarBadgeSize.xs => AppSpacing.iconSizeXs*1.4,
      AppAvatarBadgeSize.sm => AppSpacing.iconSizeSm*1.4,
      AppAvatarBadgeSize.md => AppSpacing.iconSizeMd*1.4,
      AppAvatarBadgeSize.lg => AppSpacing.iconSizeLg*1.4,
      AppAvatarBadgeSize.xl => AppSpacing.iconSizeXl*1.4,
      AppAvatarBadgeSize.xxl => AppSpacing.iconSizeXxl*1.4,
    };
  }

  /// Returns the size of the icon based on the current size variant
  double _getIconSize() {
    return switch (size) {
      AppAvatarSize.xs => AppSpacing.iconSizeSm,
      AppAvatarSize.sm => AppSpacing.iconSizeMd,
      AppAvatarSize.md => AppSpacing.iconSizeLg,
      AppAvatarSize.lg => AppSpacing.iconSizeXl,
      AppAvatarSize.xl => AppSpacing.iconSizeXl * 1.5,
      AppAvatarSize.xxl => AppSpacing.iconSizeXl * 2,
    };
  }

  /// Returns the border radius based on the current variant
  BorderRadius _getBorderRadius() {
    return switch (variant) {
      AppAvatarVariant.circular => BorderRadius.circular(_getSize() / 2),
      AppAvatarVariant.rounded => BorderRadius.circular(AppSpacing.borderRadiusMd),
      AppAvatarVariant.square => BorderRadius.zero,
    };
  }
} 