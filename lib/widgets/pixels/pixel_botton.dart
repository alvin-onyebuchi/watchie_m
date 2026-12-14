import 'package:flutter/material.dart';

class PixelButtonM extends StatefulWidget {
  final Widget child;
  final VoidCallback onPressed;
  final Color color;
  final Color borderColor;
  final Color textColor;
  final double pixelSize;

  const PixelButtonM({
    super.key,
    required this.child,
    required this.onPressed,
    required this.color,
    this.borderColor = Colors.black,
    required this.textColor,
    required this.pixelSize,
  });

  @override
  State<PixelButtonM> createState() => _PixelCurvedButtonState();
}

class _PixelCurvedButtonState extends State<PixelButtonM> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.pixelSize;

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onPressed();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: Padding(
        padding: EdgeInsets.only(
          top: _isPressed ? p : 0,
          bottom: _isPressed ? 0 : p,
        ),
        child: CustomPaint(
          painter: _PixelButtonPainter(
            color: widget.color,
            borderColor: widget.borderColor,
            pixelSize: p,
            isPressed: _isPressed,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: p * 6, vertical: p * 4),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

class _PixelButtonPainter extends CustomPainter {
  final Color color;
  final Color borderColor;
  final double pixelSize;
  final bool isPressed;

  _PixelButtonPainter({
    required this.color,
    required this.borderColor,
    required this.pixelSize,
    required this.isPressed,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p = pixelSize;
    final hsl = HSLColor.fromColor(color);
    final highlight = hsl
        .withLightness((hsl.lightness + 0.15).clamp(0.0, 1.0))
        .toColor();
    final shadow = hsl
        .withLightness((hsl.lightness - 0.2).clamp(0.0, 1.0))
        .toColor();

    final paint = Paint()..style = PaintingStyle.fill;

    // 1. Draw Bottom Drop Shadow (only when unpressed)
    if (!isPressed) {
      paint.color = borderColor;
      _drawSteppedRect(
        canvas,
        Rect.fromLTWH(0, p, size.width, size.height),
        p * 2,
        paint,
      );
    }

    // 2. Draw Outer Black Border
    paint.color = borderColor;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(0, 0, size.width, size.height),
      p * 2,
      paint,
    );

    // 3. Draw Inner 3D Bevel (Shadow / Highlight base)
    paint.color = isPressed ? highlight : shadow;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(p, p, size.width - p * 2, size.height - p * 2),
      p,
      paint,
    );

    // 4. Draw Top-Left Bevel Highlight
    paint.color = isPressed ? shadow : highlight;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(p, p, size.width - p * 3, size.height - p * 3),
      p,
      paint,
    );

    // 5. Draw Main Button Fill
    paint.color = color;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(p * 2, p * 2, size.width - p * 4, size.height - p * 4),
      p,
      paint,
    );
  }

  /// Draws a rectangle with 1-step (cut) pixel corners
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
  bool shouldRepaint(covariant _PixelButtonPainter oldDelegate) =>
      oldDelegate.isPressed != isPressed || oldDelegate.color != color;
}
