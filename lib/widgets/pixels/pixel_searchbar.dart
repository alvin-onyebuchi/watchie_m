import 'package:flutter/material.dart';
import 'package:pixelarticons/pixel.dart';

class PixelSearchBar extends StatefulWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;
  final String hintText;
  final Color backgroundColor;
  final Color borderColor;
  final Color focusBorderColor;
  final Color textColor;
  final Color hintColor;
  final double pixelSize;
  final bool enabled;

  const PixelSearchBar({
    super.key,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.hintText = 'Search...',
    this.backgroundColor = const Color.fromARGB(255, 2, 2, 2),
    this.borderColor = const Color.fromARGB(218, 236, 23, 23),
    this.focusBorderColor = const Color.fromARGB(255, 245, 24, 24),
    this.textColor = const Color.fromARGB(255, 241, 238, 238),
    this.hintColor = const Color(0xFF888888),
    this.pixelSize = 4.0,
    this.enabled = true,
  });

  @override
  State<PixelSearchBar> createState() => _PixelSearchBarState();
}

class _PixelSearchBarState extends State<PixelSearchBar> {
  late final TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _hasText = _controller.text.isNotEmpty;

    _controller.addListener(_onTextChanged);
    _focusNode.addListener(_onFocusChanged);
  }

  void _onTextChanged() {
    final hasText = _controller.text.isNotEmpty;
    if (hasText != _hasText) {
      setState(() => _hasText = hasText);
    }
  }

  void _onFocusChanged() {
    setState(() => _isFocused = _focusNode.hasFocus);
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _focusNode.removeListener(_onFocusChanged);
    _focusNode.dispose();
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.pixelSize;

    return CustomPaint(
      painter: _PixelInsetPainter(
        backgroundColor: widget.enabled
            ? widget.backgroundColor
            : const Color(0xFFE0E0E0),
        borderColor: _isFocused && widget.enabled
            ? widget.focusBorderColor
            : widget.borderColor,
        pixelSize: p,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: p * 4, vertical: p * 2),
        child: Row(
          children: [
            // Pixel-style magnifying glass icon
            Icon(
              Pixel.search,
              size: 22,
              color: widget.enabled ? widget.borderColor : widget.hintColor,
            ),
            SizedBox(width: p * 2),
            Expanded(
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                enabled: widget.enabled,
                onChanged: widget.onChanged,
                onSubmitted: widget.onSubmitted,
                cursorColor: widget.borderColor,
                cursorWidth: p, // Blocky pixel cursor
                style: TextStyle(
                  color: widget.textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  letterSpacing: 1.2,
                ),
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  hintStyle: TextStyle(
                    color: widget.hintColor,
                    fontWeight: FontWeight.normal,
                    fontSize: 16,
                    letterSpacing: 1.2,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(vertical: p * 1.5),
                ),
              ),
            ),
            // Clear ("X") button when text is present
            if (_hasText && widget.enabled)
              GestureDetector(
                onTap: () {
                  _controller.clear();
                  widget.onChanged?.call('');
                  widget.onClear?.call();
                },
                child: Padding(
                  padding: EdgeInsets.only(left: p * 2),
                  child: Icon(Pixel.close, size: 20, color: widget.borderColor),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PixelInsetPainter extends CustomPainter {
  final Color backgroundColor;
  final Color borderColor;
  final double pixelSize;

  _PixelInsetPainter({
    required this.backgroundColor,
    required this.borderColor,
    required this.pixelSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p = pixelSize;
    final hsl = HSLColor.fromColor(backgroundColor);
    final innerShadow = hsl
        .withLightness((hsl.lightness - 0.18).clamp(0.0, 1.0))
        .toColor();
    final innerHighlight = hsl
        .withLightness((hsl.lightness + 0.08).clamp(0.0, 1.0))
        .toColor();

    final paint = Paint()..style = PaintingStyle.fill;

    // 1. Outer Stepped Border (changes color on focus)
    paint.color = borderColor;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(0, 0, size.width, size.height),
      p * 2,
      paint,
    );

    // 2. Bottom-Right Inner Highlight (carved depth)
    paint.color = innerHighlight;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(p, p, size.width - p * 2, size.height - p * 2),
      p,
      paint,
    );

    // 3. Top-Left Inner Shadow (carved depth)
    paint.color = innerShadow;
    _drawSteppedRect(
      canvas,
      Rect.fromLTWH(p, p, size.width - p * 3, size.height - p * 3),
      p,
      paint,
    );

    // 4. Inner Text Field Background
    paint.color = backgroundColor;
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
  bool shouldRepaint(covariant _PixelInsetPainter oldDelegate) =>
      oldDelegate.borderColor != borderColor ||
      oldDelegate.backgroundColor != backgroundColor;
}
