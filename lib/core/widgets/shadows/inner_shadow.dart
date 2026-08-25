import 'package:flutter/material.dart';

class InnerShadow extends StatelessWidget {
  final List<BoxShadow> shadows;
  final Widget child;
  final BorderRadius borderRadius;

  const InnerShadow({
    super.key,
    required this.shadows,
    required this.child,
    this.borderRadius = BorderRadius.zero,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        Positioned.fill(
          child: IgnorePointer(
            child: ClipRRect(
              borderRadius: borderRadius,
              child: Stack(
                children: [
                  for (final shadow in shadows)
                    Positioned.fill(
                      child: CustomPaint(
                        painter: _InnerShadowPainter(shadow, borderRadius),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _InnerShadowPainter extends CustomPainter {
  final BoxShadow shadow;
  final BorderRadius borderRadius;

  _InnerShadowPainter(this.shadow, this.borderRadius);

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final RRect rrect = borderRadius.toRRect(rect);

    final Paint paint = Paint()
      ..color = shadow.color
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, shadow.blurRadius);

    final Path path = Path()
      ..fillType = PathFillType.evenOdd
      ..addRRect(rrect.shift(shadow.offset))
      ..addRect(rect.inflate(shadow.blurRadius * 2));

    canvas.clipRRect(rrect);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_InnerShadowPainter oldDelegate) =>
      shadow != oldDelegate.shadow || borderRadius != oldDelegate.borderRadius;
}
