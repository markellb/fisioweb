import 'package:flutter/material.dart';

enum AppTooltipVariant {
  surface,
  primary,
  secondary,
  error,
}

enum AppTooltipSize {
  sm,
  md,
  lg,
}

class AppTooltip extends StatelessWidget {
  final String message;
  final Widget child;
  final AppTooltipVariant variant;
  final AppTooltipSize size;
  final EdgeInsets? padding;
  final bool preferBelow;
  final double? verticalOffset;
  final bool waitDuration;
  final bool showDuration;
  final bool excludeFromSemantics;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? letterSpacing;
  final double? wordSpacing;
  final TextBaseline? textBaseline;
  final double? heightMultiplier;
  final TextLeadingDistribution? leadingDistribution;
  final Locale? locale;
  final Paint? foreground;
  final Paint? background;
  final List<Shadow>? shadows;
  final List<FontFeature>? fontFeatures;
  final List<FontVariation>? fontVariations;
  final TextDecoration? decoration;
  final Color? decorationColor;
  final TextDecorationStyle? decorationStyle;
  final double? decorationThickness;
  final String? debugLabel;
  final String? fontFamily;
  final List<String>? fontFamilyFallback;
  final String? package;
  final TextOverflow? overflow;

  const AppTooltip({
    super.key,
    required this.message,
    required this.child,
    this.variant = AppTooltipVariant.surface,
    this.size = AppTooltipSize.md,
    this.padding,
    this.preferBelow = true,
    this.verticalOffset,
    this.waitDuration = true,
    this.showDuration = true,
    this.excludeFromSemantics = false,
    this.backgroundColor,
    this.foregroundColor,
    this.fontSize,
    this.fontWeight,
    this.letterSpacing,
    this.wordSpacing,
    this.textBaseline,
    this.heightMultiplier,
    this.leadingDistribution,
    this.locale,
    this.foreground,
    this.background,
    this.shadows,
    this.fontFeatures,
    this.fontVariations,
    this.decoration,
    this.decorationColor,
    this.decorationStyle,
    this.decorationThickness,
    this.debugLabel,
    this.fontFamily,
    this.fontFamilyFallback,
    this.package,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // Determina los colores según el variant
    Color getBackgroundColor() {
      if (backgroundColor != null) return backgroundColor!;
      switch (variant) {
        case AppTooltipVariant.surface:
          return colorScheme.surface;
        case AppTooltipVariant.primary:
          return colorScheme.primary;
        case AppTooltipVariant.secondary:
          return colorScheme.secondary;
        case AppTooltipVariant.error:
          return colorScheme.error;
      }
    }

    Color getForegroundColor() {
      if (foregroundColor != null) return foregroundColor!;
      switch (variant) {
        case AppTooltipVariant.surface:
          return colorScheme.onSurface;
        case AppTooltipVariant.primary:
          return colorScheme.onPrimary;
        case AppTooltipVariant.secondary:
          return colorScheme.onSecondary;
        case AppTooltipVariant.error:
          return colorScheme.onError;
      }
    }

    EdgeInsets getPadding() {
      if (padding != null) return padding!;
      switch (size) {
        case AppTooltipSize.sm:
          return const EdgeInsets.symmetric(horizontal: 12, vertical: 6);
        case AppTooltipSize.md:
          return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
        case AppTooltipSize.lg:
          return const EdgeInsets.symmetric(horizontal: 20, vertical: 10);
      }
    }

    double getFontSize() {
      if (fontSize != null) return fontSize!;
      switch (size) {
        case AppTooltipSize.sm:
          return 12;
        case AppTooltipSize.md:
          return 14;
        case AppTooltipSize.lg:
          return 16;
      }
    }

    return Tooltip(
      message: message,
      padding: getPadding(),
      preferBelow: preferBelow,
      verticalOffset: verticalOffset ?? 0,
      waitDuration: waitDuration ? const Duration(milliseconds: 500) : Duration.zero,
      showDuration: showDuration ? const Duration(milliseconds: 1500) : null,
      excludeFromSemantics: excludeFromSemantics,
      decoration: BoxDecoration(
        color: getBackgroundColor(),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: getForegroundColor(),
            fontSize: getFontSize(),
            fontWeight: fontWeight,
            letterSpacing: letterSpacing,
            wordSpacing: wordSpacing,
            textBaseline: textBaseline,
            height: heightMultiplier,
            leadingDistribution: leadingDistribution,
            locale: locale,
            foreground: foreground,
            background: background,
            shadows: shadows,
            fontFeatures: fontFeatures,
            fontVariations: fontVariations,
            decoration: decoration,
            decorationColor: decorationColor,
            decorationStyle: decorationStyle,
            decorationThickness: decorationThickness,
            debugLabel: debugLabel,
            fontFamily: fontFamily,
            fontFamilyFallback: fontFamilyFallback,
            package: package,
            overflow: overflow,
          ),
      child: child,
    );
  }
} 