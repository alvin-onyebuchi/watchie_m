import 'package:flutter/material.dart';

class PixelNavItem {
  final Widget icon;
  final Widget? activeIcon;
  final String label;

  const PixelNavItem({
    required this.icon,
    this.activeIcon,
    required this.label,
  });
}

class PixelNavBar extends StatelessWidget {
  final List<PixelNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color backgroundColor;
  final Color activeTabColor;
  final Color borderColor;
  final Color activeTextColor;
  final Color inactiveTextColor;
  final double pixelSize;
  final bool showLabels;
  final EdgeInsetsGeometry margin;

  const PixelNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.backgroundColor = const Color(0xFFFFF8E7), // Warm retro cream
    this.activeTabColor = const Color(0xFFE53935),
    this.borderColor = Colors.black,
    this.activeTextColor = Colors.white,
    this.inactiveTextColor = Colors.black87,
    this.pixelSize = 4.0,
    this.showLabels = true,
    this.margin = const EdgeInsets.fromLTRB(16, 0, 16, 12),
  });

  @override
  Widget build(BuildContext context) {
    final p = pixelSize;

    return SafeArea(
      top: false,
      child: Padding(
        padding: margin,
        child: Padding(
          // Reserve bottom space for the 1-pixel hard drop shadow
          padding: EdgeInsets.only(bottom: p),
          child: CustomPaint(
            painter: _SteppedPixelFramePainter(
              color: backgroundColor,
              borderColor: borderColor,
              pixelSize: p,
              cornerCutMultiplier: 2.0,
              hasShadow: true,
            ),
            child: Padding(
              // Keep tabs inside the 2-pixel border + bevel
              padding: EdgeInsets.all(p * 2.5),
              child: Row(
                children: List.generate(items.length, (index) {
                  final item = items[index];
                  final isSelected = index == currentIndex;

                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => onTap(index),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: p * 0.75),
                        child: _PixelFloatingTab(
                          item: item,
                          isSelected: isSelected,
                          activeColor: activeTabColor,
                          borderColor: borderColor,
                          activeTextColor: activeTextColor,
                          inactiveTextColor: inactiveTextColor,
                          pixelSize: p,
                          showLabel: showLabels,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PixelFloatingTab extends StatelessWidget {
  final PixelNavItem item;
  final bool isSelected;
  final Color activeColor;
  final Color borderColor;
  final Color activeTextColor;
  final Color inactiveTextColor;
  final double pixelSize;
  final bool showLabel;

  const _PixelFloatingTab({
    required this.item,
    required this.isSelected,
    required this.activeColor,
    required this.borderColor,
    required this.activeTextColor,
    required this.inactiveTextColor,
    required this.pixelSize,
    required this.showLabel,
  });

  @override
  Widget build(BuildContext context) {
    final p = pixelSize;
    final Color contentColor = isSelected ? activeTextColor : inactiveTextColor;

    final Widget content = Padding(
      padding: EdgeInsets.symmetric(vertical: p * 1.75, horizontal: p),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconTheme(
            data: IconThemeData(color: contentColor, size: 20),
            child: isSelected ? (item.activeIcon ?? item.icon) : item.icon,
          ),
          if (showLabel) ...[
            SizedBox(height: p * 1.25),
            Text(
              item.label.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: contentColor,
                fontWeight: FontWeight.bold,
                fontSize: 8.5,
                letterSpacing: 0.6,
                shadows: isSelected
                    ? [
                        Shadow(
                          color: Colors.black54,
                          offset: Offset(p / 2, p / 2),
                        ),
                      ]
                    : null,
              ),
            ),
          ],
        ],
      ),
    );

    if (!isSelected) {
      return content;
    }

    return CustomPaint(
      painter: _SteppedPixelFramePainter(
        color: activeColor,
        borderColor: borderColor,
        pixelSize: p,
        cornerCutMultiplier: 1.5,
        hasShadow: false,
      ),
      child: content,
    );
  }
}

class _SteppedPixelFramePainter extends CustomPainter {
  final Color color;
  final Color borderColor;
  final double pixelSize;
  final double cornerCutMultiplier;
  final bool hasShadow;

  _SteppedPixelFramePainter({
    required this.color,
    required this.borderColor,
    required this.pixelSize,
    required this.cornerCutMultiplier,
    required this.hasShadow,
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

    // 1. Floating Drop Shadow
    if (hasShadow) {
      paint.color = borderColor;
      _drawSteppedRect(
        canvas,
        Rect.fromLTWH(0, p, size.width, size.height),
        p * cornerCutMultiplier,
        paint,
      );
    }

    // 2. Outer Stepped Border
    paint.color = borderColor;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(0, 0, size.width, size.height),
      p * cornerCutMultiplier,
      paint,
    );

    // 3. Bottom-Right Bevel Shadow
    paint.color = shadow;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(p, p, size.width - p * 2, size.height - p * 2),
      p,
      paint,
    );

    // 4. Top-Left Bevel Highlight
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
  bool shouldRepaint(covariant _SteppedPixelFramePainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.borderColor != borderColor ||
      oldDelegate.hasShadow != hasShadow;
}
