import 'dart:math' as math;
import 'package:flutter/material.dart';

class PixelCircularProgressIndicator extends StatefulWidget {
  /// Null for continuous spinning; 0.0 to 1.0 for fixed progress
  final double? value;
  final Color color;
  final Color? trackColor;
  final Color? borderColor;
  final double pixelSize;
  final int blockCount;
  final Duration duration;

  const PixelCircularProgressIndicator({
    super.key,
    this.value,
    this.color = const Color(0xFF4CAF50),
    this.trackColor = const Color(0x33000000),
    this.borderColor,
    this.pixelSize = 4.0,
    this.blockCount = 12,
    this.duration = const Duration(milliseconds: 900),
  });

  @override
  State<PixelCircularProgressIndicator> createState() =>
      _PixelCircularProgressIndicatorState();
}

class _PixelCircularProgressIndicatorState
    extends State<PixelCircularProgressIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    if (widget.value == null) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant PixelCircularProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value == null && !_controller.isAnimating) {
      _controller.repeat();
    } else if (widget.value != null && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Overall diameter scales cleanly with pixelSize
    final double diameter = widget.pixelSize * 10;

    return SizedBox(
      width: diameter,
      height: diameter,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _PixelSpinnerPainter(
              progress: widget.value,
              animationValue: _controller.value,
              color: widget.color,
              trackColor: widget.trackColor,
              borderColor: widget.borderColor,
              pixelSize: widget.pixelSize,
              blockCount: widget.blockCount,
            ),
          );
        },
      ),
    );
  }
}

class _PixelSpinnerPainter extends CustomPainter {
  final double? progress;
  final double animationValue;
  final Color color;
  final Color? trackColor;
  final Color? borderColor;
  final double pixelSize;
  final int blockCount;

  _PixelSpinnerPainter({
    required this.progress,
    required this.animationValue,
    required this.color,
    required this.trackColor,
    required this.borderColor,
    required this.pixelSize,
    required this.blockCount,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p = pixelSize;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - p;

    final paint = Paint()
      ..style = PaintingStyle.fill
      ..isAntiAlias = false;

    // Snap head index to discrete integer steps for authentic 8-bit frame motion
    final int activeHead = (animationValue * blockCount).floor() % blockCount;
    final int filledBlocks = progress != null
        ? (progress!.clamp(0.0, 1.0) * blockCount).round()
        : 0;

    for (int i = 0; i < blockCount; i++) {
      // Start at 12 o'clock (-pi / 2) and go clockwise
      final double angle = -math.pi / 2 + (2 * math.pi * i / blockCount);

      // Snap block coordinates to the pixel grid
      final double rawX = center.dx + radius * math.cos(angle) - (p / 2);
      final double rawY = center.dy + radius * math.sin(angle) - (p / 2);
      final double snappedX = (rawX / p).round() * p;
      final double snappedY = (rawY / p).round() * p;

      final rect = Rect.fromLTWH(snappedX, snappedY, p, p);

      // Determine block color / opacity
      Color? blockColor;

      if (progress != null) {
        // Determinate mode (0.0 -> 1.0)
        blockColor = i < filledBlocks ? color : trackColor;
      } else {
        // Indeterminate spinner mode with 5-step retro trail
        final int distanceBehind = (activeHead - i + blockCount) % blockCount;
        const int tailLength = 5;

        if (distanceBehind < tailLength) {
          final double opacity = 1.0 - (distanceBehind / tailLength);
          blockColor = color.withValues(alpha: opacity);
        } else {
          blockColor = trackColor;
        }
      }

      if (blockColor != null) {
        // Optional 1-pixel dark outline around active blocks
        if (borderColor != null && blockColor != trackColor) {
          paint.color = borderColor!;
          canvas.drawRect(rect.inflate(p * 0.25), paint);
        }

        paint.color = blockColor;
        canvas.drawRect(rect, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _PixelSpinnerPainter oldDelegate) =>
      oldDelegate.animationValue != animationValue ||
      oldDelegate.progress != progress ||
      oldDelegate.color != color;
}
