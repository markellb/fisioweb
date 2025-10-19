import 'package:flutter/material.dart';

/// Text style variants available in the app
enum AppTextStyle {
  /// Display styles
  displayLarge,
  displayMedium,
  displaySmall,

  /// Headline styles
  headlineLarge,
  headlineMedium,
  headlineSmall,

  /// Title styles
  titleLarge,
  titleMedium,
  titleSmall,

  /// Label styles
  labelLarge,
  labelMedium,
  labelSmall,

  /// Body styles
  bodyLarge,
  bodyMedium,
  bodySmall,
}

/// Font weight variants available in the app
enum AppFontWeight {
  /// Thin weight (100)
  thin,
  /// Extra light weight (200)
  extraLight,
  /// Light weight (300)
  light,
  /// Regular weight (400)
  regular,
  /// Medium weight (500)
  medium,
  /// Semi bold weight (600)
  semiBold,
  /// Bold weight (700)
  bold,
  /// Extra bold weight (800)
  extraBold,
  /// Black weight (900)
  black,
}

/// App typography configuration
class AppTypography {
  /// Base text theme
  static const TextTheme textTheme = TextTheme(
    // Display styles
    displayLarge: TextStyle(
      fontSize: 57,
      fontWeight: FontWeight.w400,
      letterSpacing: -0.25,
      height: 1.12,
    ),
    displayMedium: TextStyle(
      fontSize: 45,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      height: 1.15,
    ),
    displaySmall: TextStyle(
      fontSize: 36,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      height: 1.22,
    ),

    // Headline styles
    headlineLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      height: 1.25,
    ),
    headlineMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      height: 1.28,
    ),
    headlineSmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      height: 1.33,
    ),

    // Title styles
    titleLarge: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      height: 1.27,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.15,
      height: 1.5,
    ),
    titleSmall: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.1,
      height: 1.42,
    ),

    // Label styles
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.1,
      height: 1.42,
    ),
    labelMedium: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
      height: 1.33,
    ),
    labelSmall: TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
      height: 1.45,
    ),

    // Body styles
    bodyLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.5,
      height: 1.5,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.25,
      height: 1.42,
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.4,
      height: 1.33,
    ),
  );

  /// Display styles
  static TextStyle get displayLarge => textTheme.displayLarge!;
  static TextStyle get displayMedium => textTheme.displayMedium!;
  static TextStyle get displaySmall => textTheme.displaySmall!;

  /// Headline styles
  static TextStyle get headlineLarge => textTheme.headlineLarge!;
  static TextStyle get headlineMedium => textTheme.headlineMedium!;
  static TextStyle get headlineSmall => textTheme.headlineSmall!;

  /// Title styles
  static TextStyle get titleLarge => textTheme.titleLarge!;
  static TextStyle get titleMedium => textTheme.titleMedium!;
  static TextStyle get titleSmall => textTheme.titleSmall!;

  /// Label styles
  static TextStyle get labelLarge => textTheme.labelLarge!;
  static TextStyle get labelMedium => textTheme.labelMedium!;
  static TextStyle get labelSmall => textTheme.labelSmall!;

  /// Body styles
  static TextStyle get bodyLarge => textTheme.bodyLarge!;
  static TextStyle get bodyMedium => textTheme.bodyMedium!;
  static TextStyle get bodySmall => textTheme.bodySmall!;

  /// Get a TextStyle based on AppTextStyle enum
  static TextStyle getTextStyle(AppTextStyle style) {
    return switch (style) {
      AppTextStyle.displayLarge => displayLarge,
      AppTextStyle.displayMedium => displayMedium,
      AppTextStyle.displaySmall => displaySmall,
      AppTextStyle.headlineLarge => headlineLarge,
      AppTextStyle.headlineMedium => headlineMedium,
      AppTextStyle.headlineSmall => headlineSmall,
      AppTextStyle.titleLarge => titleLarge,
      AppTextStyle.titleMedium => titleMedium,
      AppTextStyle.titleSmall => titleSmall,
      AppTextStyle.labelLarge => labelLarge,
      AppTextStyle.labelMedium => labelMedium,
      AppTextStyle.labelSmall => labelSmall,
      AppTextStyle.bodyLarge => bodyLarge,
      AppTextStyle.bodyMedium => bodyMedium,
      AppTextStyle.bodySmall => bodySmall,
    };
  }

  /// Get a FontWeight based on AppFontWeight enum
  static FontWeight getFontWeight(AppFontWeight weight) {
    return switch (weight) {
      AppFontWeight.thin => FontWeight.w100,
      AppFontWeight.extraLight => FontWeight.w200,
      AppFontWeight.light => FontWeight.w300,
      AppFontWeight.regular => FontWeight.w400,
      AppFontWeight.medium => FontWeight.w500,
      AppFontWeight.semiBold => FontWeight.w600,
      AppFontWeight.bold => FontWeight.w700,
      AppFontWeight.extraBold => FontWeight.w800,
      AppFontWeight.black => FontWeight.w900,
    };
  }
} 