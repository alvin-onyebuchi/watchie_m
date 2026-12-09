import 'package:flutter/material.dart';

class PixelButtonUnclickable extends StatefulWidget {
  final String label;

  /// Pass null to make the button unclickable (disabled)
  final VoidCallback? onPressed;
  final Color color;
  final Color disabledColor;
  final Color borderColor;
  final Color textColor;
  final Color disabledTextColor;
  final double pixelSize;
  final bool isExpanded;
  final double? width;

  const PixelButtonUnclickable({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = const Color(0xFF4CAF50),
    this.disabledColor = const Color(0xFF757575),
    this.borderColor = Colors.black,
    this.textColor = Colors.white,
    this.disabledTextColor = const Color(0xFFBDBDBD),
    this.pixelSize = 4.0,
    this.isExpanded = false,
    this.width,
  });

  @override
  State<PixelButtonUnclickable> createState() => _PixelCurvedButtonState();
}

class _PixelCurvedButtonState extends State<PixelButtonUnclickable> {
  bool _isPressed = false;

  bool get _isEnabled => widget.onPressed != null;

  @override
  Widget build(BuildContext context) {
    final p = widget.pixelSize;
    final double? targetWidth = widget.isExpanded
        ? double.infinity
        : widget.width;

    // Keep button visually depressed or flat when disabled
    final bool showPressed = !_isEnabled || _isPressed;
    final Color activeColor = _isEnabled ? widget.color : widget.disabledColor;
    final Color activeTextColor = _isEnabled
        ? widget.textColor
        : widget.disabledTextColor;

    return GestureDetector(
      onTapDown: _isEnabled ? (_) => setState(() => _isPressed = true) : null,
      onTapUp: _isEnabled
          ? (_) {
              setState(() => _isPressed = false);
              widget.onPressed?.call();
            }
          : null,
      onTapCancel: _isEnabled ? () => setState(() => _isPressed = false) : null,
      child: Padding(
        padding: EdgeInsets.only(
          top: showPressed ? p : 0,
          bottom: showPressed ? 0 : p,
        ),
        child: SizedBox(
          width: targetWidth,
          child: CustomPaint(
            painter: _PixelButtonPainter(
              color: activeColor,
              borderColor: widget.borderColor,
              pixelSize: p,
              isPressed: showPressed,
              isEnabled: _isEnabled,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: p * 6, vertical: p * 4),
              child: Center(
                widthFactor: targetWidth == null ? 1.0 : null,
                child: Text(
                  widget.label.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: activeTextColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    letterSpacing: 1.5,
                    shadows: _isEnabled
                        ? [
                            Shadow(
                              color: Colors.black54,
                              offset: Offset(p / 2, p / 2),
                            ),
                          ]
                        : null,
                  ),
                ),
              ),
            ),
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
  final bool isEnabled;

  _PixelButtonPainter({
    required this.color,
    required this.borderColor,
    required this.pixelSize,
    required this.isPressed,
    required this.isEnabled,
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

    // 1. Bottom Drop Shadow (only when enabled and unpressed)
    if (!isPressed) {
      paint.color = borderColor;
      _drawSteppedRect(
        canvas,
        Rect.fromLTWH(0, p, size.width, size.height),
        p * 2,
        paint,
      );
    }

    // 2. Outer Border
    paint.color = borderColor;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(0, 0, size.width, size.height),
      p * 2,
      paint,
    );

    // 3. Inner 3D Bevel
    paint.color = !isEnabled ? shadow : (isPressed ? highlight : shadow);
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(p, p, size.width - p * 2, size.height - p * 2),
      p,
      paint,
    );

    // 4. Top-Left Bevel Highlight (flattened when disabled)
    paint.color = !isEnabled ? color : (isPressed ? shadow : highlight);
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(p, p, size.width - p * 3, size.height - p * 3),
      p,
      paint,
    );

    // 5. Main Button Fill
    paint.color = color;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(p * 2, p * 2, size.width - p * 4, size.height - p * 4),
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
  bool shouldRepaint(covariant _PixelButtonPainter oldDelegate) =>
      oldDelegate.isPressed != isPressed ||
      oldDelegate.color != color ||
      oldDelegate.isEnabled != isEnabled;
}
