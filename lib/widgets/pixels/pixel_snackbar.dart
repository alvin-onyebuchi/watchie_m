import 'package:flutter/material.dart';

enum PixelSnackBarType { info, success, warning, error }

void showPixelSnackBar(
  BuildContext context, {
  required String message,
  PixelSnackBarType type = PixelSnackBarType.info,
  Widget? icon,
  String? actionLabel,
  VoidCallback? onAction,
  Duration duration = const Duration(seconds: 3),
  double pixelSize = 4.0,
}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();

  messenger.showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      elevation: 0,
      duration: duration,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: EdgeInsets.zero,
      content: _PixelSnackBarContent(
        message: message,
        type: type,
        icon: icon,
        actionLabel: actionLabel,
        onAction: () {
          messenger.hideCurrentSnackBar();
          onAction?.call();
        },
        pixelSize: pixelSize,
      ),
    ),
  );
}

class _PixelSnackBarContent extends StatelessWidget {
  final String message;
  final PixelSnackBarType type;
  final Widget? icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final double pixelSize;

  const _PixelSnackBarContent({
    required this.message,
    required this.type,
    this.icon,
    this.actionLabel,
    this.onAction,
    required this.pixelSize,
  });

  Color _getBackgroundColor() {
    switch (type) {
      case PixelSnackBarType.success:
        return const Color(0xFF4CAF50);
      case PixelSnackBarType.warning:
        return const Color(0xFFFFB300);
      case PixelSnackBarType.error:
        return const Color(0xFFE53935);
      case PixelSnackBarType.info:
        return const Color(0xFF263238);
    }
  }

  Color _getTextColor() {
    return type == PixelSnackBarType.warning ? Colors.black : Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final p = pixelSize;
    final bgColor = _getBackgroundColor();
    final textColor = _getTextColor();

    return Padding(
      // Reserve space for the bottom hard drop shadow
      padding: EdgeInsets.only(bottom: p),
      child: CustomPaint(
        painter: _PixelSnackBarPainter(
          color: bgColor,
          borderColor: Colors.black,
          pixelSize: p,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: p * 4, vertical: p * 3.5),
          child: Row(
            children: [
              if (icon != null) ...[
                IconTheme(
                  data: IconThemeData(color: textColor, size: 20),
                  child: icon!,
                ),
                SizedBox(width: p * 3),
              ],
              Expanded(
                child: Text(
                  message.toUpperCase(),
                  style: TextStyle(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                    height: 1.4,
                    letterSpacing: 1.0,
                    shadows: type == PixelSnackBarType.warning
                        ? null
                        : [
                            Shadow(
                              color: Colors.black54,
                              offset: Offset(p / 2, p / 2),
                            ),
                          ],
                  ),
                ),
              ),
              if (actionLabel != null) ...[
                SizedBox(width: p * 2.5),
                GestureDetector(
                  onTap: onAction,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: p * 2.5,
                      vertical: p * 1.5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      border: Border.all(color: textColor, width: p / 2),
                    ),
                    child: Text(
                      actionLabel!.toUpperCase(),
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PixelSnackBarPainter extends CustomPainter {
  final Color color;
  final Color borderColor;
  final double pixelSize;

  _PixelSnackBarPainter({
    required this.color,
    required this.borderColor,
    required this.pixelSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p = pixelSize;
    final hsl = HSLColor.fromColor(color);
    final highlight = hsl
        .withLightness((hsl.lightness + 0.14).clamp(0.0, 1.0))
        .toColor();
    final shadow = hsl
        .withLightness((hsl.lightness - 0.18).clamp(0.0, 1.0))
        .toColor();

    final paint = Paint()..style = PaintingStyle.fill;

    // 1. Hard Bottom Drop Shadow
    paint.color = borderColor;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(0, p, size.width, size.height),
      p * 2,
      paint,
    );

    // 2. Outer Pixel Border
    paint.color = borderColor;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(0, 0, size.width, size.height),
      p * 2,
      paint,
    );

    // 3. Bottom-Right Shadow Bevel
    paint.color = shadow;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(p, p, size.width - p * 2, size.height - p * 2),
      p,
      paint,
    );

    // 4. Top-Left Highlight Bevel
    paint.color = highlight;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(p, p, size.width - p * 3, size.height - p * 3),
      p,
      paint,
    );

    // 5. Inner Fill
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
  bool shouldRepaint(covariant _PixelSnackBarPainter oldDelegate) =>
      oldDelegate.color != color;
}
