import 'package:flutter/material.dart';

/// Spacing system for consistent margins and padding
class AppSpacing {
  // Base spacing unit (4dp)
  static const double base = 4.0;

  // Spacing scale
  static const double xs = base; // 4dp
  static const double sm = base * 2; // 8dp
  static const double md = base * 3; // 12dp
  static const double lg = base * 4; // 16dp
  static const double xl = base * 6; // 24dp
  static const double xxl = base * 8; // 32dp
  static const double xxxl = base * 12; // 48dp

  // Common spacing patterns
  static const EdgeInsetsGeometry pagePadding = EdgeInsets.all(lg);
  static const EdgeInsetsGeometry cardPadding = EdgeInsets.all(md);
  static const EdgeInsetsGeometry buttonPadding = EdgeInsets.symmetric(
    horizontal: lg,
    vertical: sm,
  );
  static const EdgeInsetsGeometry inputPadding = EdgeInsets.symmetric(
    horizontal: md,
    vertical: sm,
  );
  static const EdgeInsetsGeometry listItemPadding = EdgeInsets.symmetric(
    horizontal: md,
    vertical: sm,
  );
  static const EdgeInsetsGeometry iconPadding = EdgeInsets.all(sm);

  // Spacing between elements
  static const double betweenElements = md;
  static const double betweenSections = xl;
  static const double betweenLargeSections = xxl;

  // Border radius
  static const double borderRadiusSm = base;
  static const double borderRadiusMd = base * 2;
  static const double borderRadiusLg = base * 3;
  static const double borderRadiusXl = base * 4;

  // Icons
  static const double iconSizeXs = base * 2; // 8dp
  static const double iconSizeSm = base * 3; // 12dp
  static const double iconSizeMd = base * 4; // 16dp
  static const double iconSizeLg = base * 5; // 20dp
  static const double iconSizeXl = base * 6; // 24dp
  static const double iconSizeXxl = base * 7; // 28dp
  // Dividers
  static const double dividerThickness = 1.0;
  static const double dividerIndent = lg;
  static const double dividerEndIndent = lg;

  // Shadows
  static const List<BoxShadow> shadowSm = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 4,
      offset: Offset(0, 2),
    ),
  ];
  static const List<BoxShadow> shadowMd = [
    BoxShadow(
      color: Color(0x26000000),
      blurRadius: 8,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> shadowLg = [
    BoxShadow(
      color: Color(0x33000000),
      blurRadius: 16,
      offset: Offset(0, 8),
    ),
  ];

  // Transitions
  static const Duration transitionDuration = Duration(milliseconds: 300);
  static const Curve transitionCurve = Curves.easeInOut;

  // Shadow properties
  static const double shadowBlur = 4.0;
  static const double shadowOffset = 2.0;
  static const double shadowSpread = 0.0;
} 