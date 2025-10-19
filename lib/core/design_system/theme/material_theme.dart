import "package:flutter/material.dart";

class MaterialTheme {
  final TextTheme textTheme;

  const MaterialTheme(this.textTheme);

  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff005da7),
      surfaceTint: Color(0xff0060ac),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff2976c7),
      onPrimaryContainer: Color(0xfffdfcff),
      secondary: Color(0xff496080),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xffc1d9fe),
      onSecondaryContainer: Color(0xff485e7e),
      tertiary: Color(0xff834194),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff9e5aae),
      onTertiaryContainer: Color(0xfffffbff),
      error: Color(0xffba1a1a),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffffdad6),
      onErrorContainer: Color(0xff93000a),
      surface: Color(0xfff8f9ff),
      onSurface: Color(0xff191c21),
      onSurfaceVariant: Color(0xff414751),
      outline: Color(0xff717783),
      outlineVariant: Color(0xffc1c7d3),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff2e3036),
      inversePrimary: Color(0xffa4c9ff),
      primaryFixed: Color(0xffd4e3ff),
      onPrimaryFixed: Color(0xff001c39),
      primaryFixedDim: Color(0xffa4c9ff),
      onPrimaryFixedVariant: Color(0xff004883),
      secondaryFixed: Color(0xffd4e3ff),
      onSecondaryFixed: Color(0xff001c39),
      secondaryFixedDim: Color(0xffb1c8ed),
      onSecondaryFixedVariant: Color(0xff314867),
      tertiaryFixed: Color(0xfffcd7ff),
      onTertiaryFixed: Color(0xff340043),
      tertiaryFixedDim: Color(0xfff2afff),
      onTertiaryFixedVariant: Color(0xff6b2a7c),
      surfaceDim: Color(0xffd8dae1),
      surfaceBright: Color(0xfff8f9ff),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfff2f3fb),
      surfaceContainer: Color(0xffecedf5),
      surfaceContainerHigh: Color(0xffe6e8ef),
      surfaceContainerHighest: Color(0xffe1e2e9),
    );
  }

  ThemeData light() {
    return theme(lightScheme());
  }

  static ColorScheme lightMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff003767),
      surfaceTint: Color(0xff0060ac),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff1c6fbe),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff203755),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff586e8f),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff58166a),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff9652a6),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff740006),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffcf2c27),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfff8f9ff),
      onSurface: Color(0xff0e1116),
      onSurfaceVariant: Color(0xff303640),
      outline: Color(0xff4d535d),
      outlineVariant: Color(0xff676d78),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff2e3036),
      inversePrimary: Color(0xffa4c9ff),
      primaryFixed: Color(0xff1c6fbe),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xff00569b),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff586e8f),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff3f5675),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xff9652a6),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff7b398c),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffc4c6cd),
      surfaceBright: Color(0xfff8f9ff),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfff2f3fb),
      surfaceContainer: Color(0xffe6e8ef),
      surfaceContainerHigh: Color(0xffdbdce4),
      surfaceContainerHighest: Color(0xffd0d1d8),
    );
  }

  ThemeData lightMediumContrast() {
    return theme(lightMediumContrastScheme());
  }

  static ColorScheme lightHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff002d55),
      surfaceTint: Color(0xff0060ac),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff004a87),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff142d4a),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff334a69),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff4c065f),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff6e2d7f),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff600004),
      onError: Color(0xffffffff),
      errorContainer: Color(0xff98000a),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfff8f9ff),
      onSurface: Color(0xff000000),
      onSurfaceVariant: Color(0xff000000),
      outline: Color(0xff262c36),
      outlineVariant: Color(0xff434954),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff2e3036),
      inversePrimary: Color(0xffa4c9ff),
      primaryFixed: Color(0xff004a87),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xff003361),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff334a69),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff1c3451),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xff6e2d7f),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff541166),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffb7b8bf),
      surfaceBright: Color(0xfff8f9ff),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xffeff0f8),
      surfaceContainer: Color(0xffe1e2e9),
      surfaceContainerHigh: Color(0xffd2d4db),
      surfaceContainerHighest: Color(0xffc4c6cd),
    );
  }

  ThemeData lightHighContrast() {
    return theme(lightHighContrastScheme());
  }

  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffa4c9ff),
      surfaceTint: Color(0xffa4c9ff),
      onPrimary: Color(0xff00315d),
      primaryContainer: Color(0xff4d93e5),
      onPrimaryContainer: Color(0xff00274c),
      secondary: Color(0xffb1c8ed),
      onSecondary: Color(0xff19314f),
      secondaryContainer: Color(0xff314867),
      onSecondaryContainer: Color(0xff9fb7db),
      tertiary: Color(0xfff2afff),
      onTertiary: Color(0xff510e64),
      tertiaryContainer: Color(0xffbd76cd),
      onTertiaryContainer: Color(0xff460059),
      error: Color(0xffffb4ab),
      onError: Color(0xff690005),
      errorContainer: Color(0xff93000a),
      onErrorContainer: Color(0xffffdad6),
      surface: Color(0xff101418),
      onSurface: Color(0xffe1e2e9),
      onSurfaceVariant: Color(0xffc1c7d3),
      outline: Color(0xff8b919d),
      outlineVariant: Color(0xff414751),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffe1e2e9),
      inversePrimary: Color(0xff0060ac),
      primaryFixed: Color(0xffd4e3ff),
      onPrimaryFixed: Color(0xff001c39),
      primaryFixedDim: Color(0xffa4c9ff),
      onPrimaryFixedVariant: Color(0xff004883),
      secondaryFixed: Color(0xffd4e3ff),
      onSecondaryFixed: Color(0xff001c39),
      secondaryFixedDim: Color(0xffb1c8ed),
      onSecondaryFixedVariant: Color(0xff314867),
      tertiaryFixed: Color(0xfffcd7ff),
      onTertiaryFixed: Color(0xff340043),
      tertiaryFixedDim: Color(0xfff2afff),
      onTertiaryFixedVariant: Color(0xff6b2a7c),
      surfaceDim: Color(0xff101418),
      surfaceBright: Color(0xff36393f),
      surfaceContainerLowest: Color(0xff0b0e13),
      surfaceContainerLow: Color(0xff191c21),
      surfaceContainer: Color(0xff1d2025),
      surfaceContainerHigh: Color(0xff272a2f),
      surfaceContainerHighest: Color(0xff32353a),
    );
  }

  ThemeData dark() {
    return theme(darkScheme());
  }

  static ColorScheme darkMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffc9deff),
      surfaceTint: Color(0xffa4c9ff),
      onPrimary: Color(0xff00264a),
      primaryContainer: Color(0xff4d93e5),
      onPrimaryContainer: Color(0xff000000),
      secondary: Color(0xffc9deff),
      onSecondary: Color(0xff0c2643),
      secondaryContainer: Color(0xff7b92b5),
      onSecondaryContainer: Color(0xff000000),
      tertiary: Color(0xfffaceff),
      onTertiary: Color(0xff440056),
      tertiaryContainer: Color(0xffbd76cd),
      onTertiaryContainer: Color(0xff000000),
      error: Color(0xffffd2cc),
      onError: Color(0xff540003),
      errorContainer: Color(0xffff5449),
      onErrorContainer: Color(0xff000000),
      surface: Color(0xff101418),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xffd7dce9),
      outline: Color(0xffacb2be),
      outlineVariant: Color(0xff8b909c),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffe1e2e9),
      inversePrimary: Color(0xff004985),
      primaryFixed: Color(0xffd4e3ff),
      onPrimaryFixed: Color(0xff001127),
      primaryFixedDim: Color(0xffa4c9ff),
      onPrimaryFixedVariant: Color(0xff003767),
      secondaryFixed: Color(0xffd4e3ff),
      onSecondaryFixed: Color(0xff001127),
      secondaryFixedDim: Color(0xffb1c8ed),
      onSecondaryFixedVariant: Color(0xff203755),
      tertiaryFixed: Color(0xfffcd7ff),
      onTertiaryFixed: Color(0xff23002e),
      tertiaryFixedDim: Color(0xfff2afff),
      onTertiaryFixedVariant: Color(0xff58166a),
      surfaceDim: Color(0xff101418),
      surfaceBright: Color(0xff42444a),
      surfaceContainerLowest: Color(0xff05070c),
      surfaceContainerLow: Color(0xff1b1e23),
      surfaceContainer: Color(0xff25282d),
      surfaceContainerHigh: Color(0xff303338),
      surfaceContainerHighest: Color(0xff3b3e43),
    );
  }

  ThemeData darkMediumContrast() {
    return theme(darkMediumContrastScheme());
  }

  static ColorScheme darkHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffe9f0ff),
      surfaceTint: Color(0xffa4c9ff),
      onPrimary: Color(0xff000000),
      primaryContainer: Color(0xff9cc5ff),
      onPrimaryContainer: Color(0xff000b1d),
      secondary: Color(0xffe9f0ff),
      onSecondary: Color(0xff000000),
      secondaryContainer: Color(0xffadc4e9),
      onSecondaryContainer: Color(0xff000b1d),
      tertiary: Color(0xffffeafe),
      onTertiary: Color(0xff000000),
      tertiaryContainer: Color(0xfff1a9ff),
      onTertiaryContainer: Color(0xff1a0023),
      error: Color(0xffffece9),
      onError: Color(0xff000000),
      errorContainer: Color(0xffffaea4),
      onErrorContainer: Color(0xff220001),
      surface: Color(0xff101418),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xffffffff),
      outline: Color(0xffebf0fd),
      outlineVariant: Color(0xffbdc3cf),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffe1e2e9),
      inversePrimary: Color(0xff004985),
      primaryFixed: Color(0xffd4e3ff),
      onPrimaryFixed: Color(0xff000000),
      primaryFixedDim: Color(0xffa4c9ff),
      onPrimaryFixedVariant: Color(0xff001127),
      secondaryFixed: Color(0xffd4e3ff),
      onSecondaryFixed: Color(0xff000000),
      secondaryFixedDim: Color(0xffb1c8ed),
      onSecondaryFixedVariant: Color(0xff001127),
      tertiaryFixed: Color(0xfffcd7ff),
      onTertiaryFixed: Color(0xff000000),
      tertiaryFixedDim: Color(0xfff2afff),
      onTertiaryFixedVariant: Color(0xff23002e),
      surfaceDim: Color(0xff101418),
      surfaceBright: Color(0xff4d5056),
      surfaceContainerLowest: Color(0xff000000),
      surfaceContainerLow: Color(0xff1d2025),
      surfaceContainer: Color(0xff2e3036),
      surfaceContainerHigh: Color(0xff393b41),
      surfaceContainerHighest: Color(0xff44474d),
    );
  }

  ThemeData darkHighContrast() {
    return theme(darkHighContrastScheme());
  }


  ThemeData theme(ColorScheme colorScheme) => ThemeData(
     useMaterial3: true,
     brightness: colorScheme.brightness,
     colorScheme: colorScheme,
     textTheme: textTheme.apply(
       bodyColor: colorScheme.onSurface,
       displayColor: colorScheme.onSurface,
     ),
     scaffoldBackgroundColor: colorScheme.background,
     canvasColor: colorScheme.surface,
  );


  List<ExtendedColor> get extendedColors => [
  ];
}

class ExtendedColor {
  final Color seed, value;
  final ColorFamily light;
  final ColorFamily lightHighContrast;
  final ColorFamily lightMediumContrast;
  final ColorFamily dark;
  final ColorFamily darkHighContrast;
  final ColorFamily darkMediumContrast;

  const ExtendedColor({
    required this.seed,
    required this.value,
    required this.light,
    required this.lightHighContrast,
    required this.lightMediumContrast,
    required this.dark,
    required this.darkHighContrast,
    required this.darkMediumContrast,
  });
}

class ColorFamily {
  const ColorFamily({
    required this.color,
    required this.onColor,
    required this.colorContainer,
    required this.onColorContainer,
  });

  final Color color;
  final Color onColor;
  final Color colorContainer;
  final Color onColorContainer;
}
