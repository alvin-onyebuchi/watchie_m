import 'package:flutter/material.dart';

enum PixelContainerStyle { raised, inset, flat }

class PixelContainer extends StatelessWidget {
  final Widget child;
  final String? title;
  final Color color;
  final Color? titleBarColor;
  final Color borderColor;
  final Color titleTextColor;
  final double pixelSize;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;
  final PixelContainerStyle style;
  final bool hasShadow;

  const PixelContainer({
    super.key,
    required this.child,
    this.title,
    this.color = const Color(0xFFFFF8E7), // Warm retro parchment/cream default
    this.titleBarColor,
    this.borderColor = Colors.black,
    this.titleTextColor = Colors.white,
    this.pixelSize = 4.0,
    this.padding,
    this.width,
    this.height,
    this.style = PixelContainerStyle.raised,
    this.hasShadow = true,
  });

  @override
  Widget build(BuildContext context) {
    final p = pixelSize;
    final effectivePadding = padding ?? EdgeInsets.all(p * 4);

    return Padding(
      // Reserve bottom space if drop shadow is active
      padding: EdgeInsets.only(bottom: hasShadow ? p : 0),
      child: SizedBox(
        width: width,
        height: height,
        child: CustomPaint(
          painter: _PixelContainerPainter(
            color: color,
            borderColor: borderColor,
            pixelSize: p,
            style: style,
            hasShadow: hasShadow,
          ),
          child: Padding(
            // Keep content inside the 2-pixel inner border
            padding: EdgeInsets.all(p * 2),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (title != null) ...[
                  Container(
                    color: titleBarColor ?? borderColor,
                    padding: EdgeInsets.symmetric(
                      horizontal: p * 3,
                      vertical: p * 2,
                    ),
                    child: Text(
                      title!.toUpperCase(),
                      style: TextStyle(
                        color: titleTextColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ],
                Padding(padding: effectivePadding, child: child),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PixelContainerPainter extends CustomPainter {
  final Color color;
  final Color borderColor;
  final double pixelSize;
  final PixelContainerStyle style;
  final bool hasShadow;

  _PixelContainerPainter({
    required this.color,
    required this.borderColor,
    required this.pixelSize,
    required this.style,
    required this.hasShadow,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p = pixelSize;
    final hsl = HSLColor.fromColor(color);
    final highlight = hsl
        .withLightness((hsl.lightness + 0.1).clamp(0.0, 1.0))
        .toColor();
    final shadow = hsl
        .withLightness((hsl.lightness - 0.18).clamp(0.0, 1.0))
        .toColor();

    final paint = Paint()..style = PaintingStyle.fill;

    // 1. Optional Hard Drop Shadow
    if (hasShadow) {
      paint.color = borderColor;
      _drawSteppedRect(
        canvas,
        Rect.fromLTWH(0, p, size.width, size.height),
        p * 2,
        paint,
      );
    }

    // 2. Outer Stepped Border
    paint.color = borderColor;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(0, 0, size.width, size.height),
      p * 2,
      paint,
    );

    // 3. Bevel Shading (Raised vs Inset vs Flat)
    if (style != PixelContainerStyle.flat) {
      final isRaised = style == PixelContainerStyle.raised;

      // Bottom-Right Edge
      paint.color = isRaised ? shadow : highlight;
      _drawSteppedRect(
        canvas,
        Rect.fromLTWH(p, p, size.width - p * 2, size.height - p * 2),
        p,
        paint,
      );

      // Top-Left Edge
      paint.color = isRaised ? highlight : shadow;
      _drawSteppedRect(
        canvas,
        Rect.fromLTWH(p, p, size.width - p * 3, size.height - p * 3),
        p,
        paint,
      );
    }

    // 4. Main Container Fill
    final insetOffset = style == PixelContainerStyle.flat ? p : p * 2;
    paint.color = color;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(
        insetOffset,
        insetOffset,
        size.width - insetOffset * 2,
        size.height - insetOffset * 2,
      ),
      p,
      paint,
    );
  }

  void _drawSteppedRect(Canvas canvas, Rect rect, double cut, Paint paint) {
    final path = Path()
      ..moveTo(rect.left + cut, rect.top)
      ..lineTo(rect.right - cut, rect.top)
      ..lineTo(rect.right - cut, rect.top + cut)
      ..lineTo(rect.right, rect.top + cut)
      ..lineTo(rect.right, rect.bottom - cut)
      ..lineTo(rect.right - cut, rect.bottom - cut)
      ..lineTo(rect.right - cut, rect.bottom)
      ..lineTo(rect.left + cut, rect.bottom)
      ..lineTo(rect.left + cut, rect.bottom - cut)
      ..lineTo(rect.left, rect.bottom - cut)
      ..lineTo(rect.left, rect.top + cut)
      ..lineTo(rect.left + cut, rect.top + cut)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _PixelContainerPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.borderColor != borderColor ||
      oldDelegate.style != style ||
      oldDelegate.hasShadow != hasShadow;
}
