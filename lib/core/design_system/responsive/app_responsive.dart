import 'package:flutter/material.dart';

/// A utility class for handling responsive design across different platforms
class AppResponsive {
  /// Get the current screen size
  static Size getScreenSize(BuildContext context) {
    return MediaQuery.of(context).size;
  }

  /// Get the current screen width
  static double getScreenWidth(BuildContext context) {
    return getScreenSize(context).width;
  }

  /// Get the current screen height
  static double getScreenHeight(BuildContext context) {
    return getScreenSize(context).height;
  }

  /// Check if the current device is a mobile device
  static bool isMobile(BuildContext context) {
    return getScreenWidth(context) < 600;
  }

  /// Check if the current device is a tablet
  static bool isTablet(BuildContext context) {
    return getScreenWidth(context) >= 600 && getScreenWidth(context) < 1200;
  }

  /// Check if the current device is a desktop
  static bool isDesktop(BuildContext context) {
    return getScreenWidth(context) >= 1200;
  }

  /// Get responsive padding based on screen size
  static EdgeInsets getResponsivePadding(BuildContext context) {
    if (isMobile(context)) {
      return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
    } else if (isTablet(context)) {
      return const EdgeInsets.symmetric(horizontal: 24, vertical: 12);
    } else {
      return const EdgeInsets.symmetric(horizontal: 32, vertical: 16);
    }
  }

  /// Get responsive margin based on screen size
  static EdgeInsets getResponsiveMargin(BuildContext context) {
    if (isMobile(context)) {
      return const EdgeInsets.symmetric(horizontal: 8, vertical: 4);
    } else if (isTablet(context)) {
      return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
    } else {
      return const EdgeInsets.symmetric(horizontal: 24, vertical: 12);
    }
  }

  /// Get responsive font size based on screen size
  static double getResponsiveFontSize(BuildContext context, double baseSize) {
    if (isMobile(context)) {
      return baseSize;
    } else if (isTablet(context)) {
      return baseSize * 1.1;
    } else {
      return baseSize * 1.2;
    }
  }

  /// Get responsive icon size based on screen size
  static double getResponsiveIconSize(BuildContext context, double baseSize) {
    if (isMobile(context)) {
      return baseSize;
    } else if (isTablet(context)) {
      return baseSize * 1.2;
    } else {
      return baseSize * 1.4;
    }
  }

  /// Get responsive border radius based on screen size
  static double getResponsiveBorderRadius(BuildContext context, double baseRadius) {
    if (isMobile(context)) {
      return baseRadius;
    } else if (isTablet(context)) {
      return baseRadius * 1.1;
    } else {
      return baseRadius * 1.2;
    }
  }

  /// Get responsive button padding based on screen size
  static EdgeInsets getResponsiveButtonPadding(BuildContext context) {
    if (isMobile(context)) {
      return const EdgeInsets.symmetric(horizontal: 12, vertical: 8);
    } else if (isTablet(context)) {
      return const EdgeInsets.symmetric(horizontal: 16, vertical: 12);
    } else {
      return const EdgeInsets.symmetric(horizontal: 20, vertical: 16);
    }
  }

  /// Get responsive list item height based on screen size
  static double getResponsiveListItemHeight(BuildContext context, double baseHeight) {
    if (isMobile(context)) {
      return baseHeight;
    } else if (isTablet(context)) {
      return baseHeight * 1.1;
    } else {
      return baseHeight * 1.2;
    }
  }

  /// Get responsive dialog width based on screen size
  static double getResponsiveDialogWidth(BuildContext context) {
    if (isMobile(context)) {
      return getScreenWidth(context) * 0.9;
    } else if (isTablet(context)) {
      return getScreenWidth(context) * 0.7;
    } else {
      return getScreenWidth(context) * 0.5;
    }
  }

  /// Get responsive grid cross axis count based on screen size
  static int getResponsiveGridCount(BuildContext context) {
    if (isMobile(context)) {
      return 1;
    } else if (isTablet(context)) {
      return 2;
    } else {
      return 3;
    }
  }
} 