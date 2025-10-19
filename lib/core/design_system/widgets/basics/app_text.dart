import 'package:flutter/material.dart';
import '../../typography/app_typography.dart';

/// Widget de texto que usa la tipografía y colores del design system
class AppText extends StatelessWidget {
  final String data;
  final AppTextStyle style;
  final Color? color;
  final TextAlign? textAlign;
  final AppFontWeight fontWeight;
  final int? maxLines;
  final TextOverflow? overflow;

  const AppText(
    this.data, {
    super.key,
    this.style = AppTextStyle.bodyMedium,
    this.color,
    this.textAlign,
    this.fontWeight = AppFontWeight.regular,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    final baseStyle = AppTypography.getTextStyle(style);
    return Text(
      data,
      style: baseStyle.copyWith(
        color: color ?? baseStyle.color,
        fontWeight: AppTypography.getFontWeight(fontWeight),
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}