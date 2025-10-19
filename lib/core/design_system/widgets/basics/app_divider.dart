import 'package:flutter/material.dart';

enum AppDividerVariant {
  solid,
  dashed,
  dotted,
}

enum AppDividerSize {
  thin,
  regular,
  thick,
}

class AppDivider extends StatelessWidget {
  final AppDividerVariant variant;
  final AppDividerSize size;
  final double? indent;
  final double? endIndent;
  final Color? color;
  final bool isVertical;

  const AppDivider({
    super.key,
    this.variant = AppDividerVariant.solid,
    this.size = AppDividerSize.regular,
    this.indent,
    this.endIndent,
    this.color,
    this.isVertical = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    double _getThickness() {
      switch (size) {
        case AppDividerSize.thin:
          return 0.5;
        case AppDividerSize.regular:
          return 1.0;
        case AppDividerSize.thick:
          return 2.0;
      }
    }

    Widget _buildDivider() {
      final thickness = _getThickness();
      final dividerColor = color ?? colorScheme.outlineVariant;

      if (variant == AppDividerVariant.solid) {
        if (isVertical) {
          return VerticalDivider(
            width: thickness,
            thickness: thickness,
            indent: indent,
            endIndent: endIndent,
            color: dividerColor,
          );
        }
        return Divider(
          height: thickness,
          thickness: thickness,
          indent: indent,
          endIndent: endIndent,
          color: dividerColor,
        );
      }

      final dashWidth = variant == AppDividerVariant.dashed ? 4.0 : 2.0;
      final dashSpace = variant == AppDividerVariant.dashed ? 4.0 : 2.0;
      final totalLength = isVertical ? 100.0 : double.infinity;

      return CustomPaint(
        size: Size(
          isVertical ? thickness : totalLength,
          isVertical ? totalLength : thickness,
        ),
        painter: _DashedDividerPainter(
          color: dividerColor,
          dashWidth: dashWidth,
          dashSpace: dashSpace,
          isVertical: isVertical,
          indent: indent ?? 0,
          endIndent: endIndent ?? 0,
        ),
      );
    }

    return _buildDivider();
  }
}

class _DashedDividerPainter extends CustomPainter {
  final Color color;
  final double dashWidth;
  final double dashSpace;
  final bool isVertical;
  final double indent;
  final double endIndent;

  _DashedDividerPainter({
    required this.color,
    required this.dashWidth,
    required this.dashSpace,
    required this.isVertical,
    required this.indent,
    required this.endIndent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = isVertical ? size.width : size.height
      ..strokeCap = StrokeCap.square;

    final startPoint = isVertical
        ? Offset(size.width / 2, indent)
        : Offset(indent, size.height / 2);
    final endPoint = isVertical
        ? Offset(size.width / 2, size.height - endIndent)
        : Offset(size.width - endIndent, size.height / 2);

    if (isVertical) {
      double currentY = startPoint.dy;
      while (currentY < endPoint.dy) {
        canvas.drawLine(
          Offset(startPoint.dx, currentY),
          Offset(startPoint.dx, currentY + dashWidth),
          paint,
        );
        currentY += dashWidth + dashSpace;
      }
    } else {
      double currentX = startPoint.dx;
      while (currentX < endPoint.dx) {
        canvas.drawLine(
          Offset(currentX, startPoint.dy),
          Offset(currentX + dashWidth, startPoint.dy),
          paint,
        );
        currentX += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
} 