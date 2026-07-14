import 'dart:math' as math;
import 'package:flutter/material.dart';

/// A background that combines two ambient effects:
/// 1. Softly floating hand-drawn style doodles (stars, squiggles, rings, crosses)
/// 2. Expanding ripple rings that bloom outward from wherever the user taps
///
/// Wrap any screen content with this widget to get the effect behind it:
///
/// ```dart
/// DoodleRippleBackground(
///   child: YourScreenContent(),
/// )
/// ```
class DoodleRippleBackground extends StatefulWidget {
  const DoodleRippleBackground({
    super.key,
    required this.child,
    this.doodleCount = 12,
    this.gradientColors = const [
      Color(0xFF1B1A2E),
      Color(0xFF2B2A4A),
      Color(0xFF3A2F5C),
    ],
    this.doodleColor = const Color(0xFFFCEEDD),
    this.rippleColor = const Color(0xFFFF8A65),
  });

  final Widget child;
  final int doodleCount;
  final List<Color> gradientColors;
  final Color doodleColor;
  final Color rippleColor;

  @override
  State<DoodleRippleBackground> createState() => _DoodleRippleBackgroundState();
}

class _DoodleRippleBackgroundState extends State<DoodleRippleBackground>
    with TickerProviderStateMixin {
  late final AnimationController _floatController;
  late final List<_Doodle> _doodles;
  final List<_Ripple> _ripples = [];

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 26),
    )..repeat();
    _doodles = _generateDoodles(widget.doodleCount);
  }

  List<_Doodle> _generateDoodles(int count) {
    final rng = math.Random(11);
    final shapes = _DoodleShape.values;
    return List.generate(count, (i) {
      return _Doodle(
        shape: shapes[i % shapes.length],
        anchor: Offset(rng.nextDouble(), rng.nextDouble()),
        size: 16 + rng.nextDouble() * 24,
        phase: rng.nextDouble() * math.pi * 2,
        speedX: 0.5 + rng.nextDouble() * 0.7,
        speedY: 0.5 + rng.nextDouble() * 0.7,
        amplitude: 0.02 + rng.nextDouble() * 0.035,
        opacity: 0.10 + rng.nextDouble() * 0.16,
        strokeWidth: 1.4 + rng.nextDouble() * 1.2,
      );
    });
  }

  void _addRipple(Offset position) {
    final controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    late final _Ripple ripple;
    ripple = _Ripple(position: position, controller: controller);
    controller.addListener(() => setState(() {}));
    controller.forward().whenComplete(() {
      if (!mounted) return;
      setState(() => _ripples.remove(ripple));
      controller.dispose();
    });
    setState(() => _ripples.add(ripple));
  }

  @override
  void dispose() {
    _floatController.dispose();
    for (final r in _ripples) {
      r.controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTapDown: (details) => _addRipple(details.localPosition),
      child: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: widget.gradientColors,
              ),
            ),
          ),
          AnimatedBuilder(
            animation: _floatController,
            builder: (context, _) {
              return CustomPaint(
                painter: _DoodleRipplePainter(
                  floatValue: _floatController.value,
                  doodles: _doodles,
                  ripples: _ripples,
                  doodleColor: widget.doodleColor,
                  rippleColor: widget.rippleColor,
                ),
              );
            },
          ),
          widget.child,
        ],
      ),
    );
  }
}

enum _DoodleShape { star, squiggle, ring, cross, wave }

class _Doodle {
  _Doodle({
    required this.shape,
    required this.anchor,
    required this.size,
    required this.phase,
    required this.speedX,
    required this.speedY,
    required this.amplitude,
    required this.opacity,
    required this.strokeWidth,
  });

  final _DoodleShape shape;
  final Offset anchor; // fractional position (0-1) within the canvas
  final double size;
  final double phase;
  final double speedX;
  final double speedY;
  final double amplitude; // fractional drift amplitude
  final double opacity;
  final double strokeWidth;
}

class _Ripple {
  _Ripple({required this.position, required this.controller});
  final Offset position;
  final AnimationController controller;
}

class _DoodleRipplePainter extends CustomPainter {
  _DoodleRipplePainter({
    required this.floatValue,
    required this.doodles,
    required this.ripples,
    required this.doodleColor,
    required this.rippleColor,
  });

  final double floatValue;
  final List<_Doodle> doodles;
  final List<_Ripple> ripples;
  final Color doodleColor;
  final Color rippleColor;

  @override
  void paint(Canvas canvas, Size size) {
    _paintDoodles(canvas, size);
    _paintRipples(canvas, size);
  }

  void _paintDoodles(Canvas canvas, Size size) {
    final t = floatValue * 2 * math.pi;
    for (final d in doodles) {
      final dx = math.sin(t * d.speedX + d.phase) * d.amplitude * size.width;
      final dy = math.cos(t * d.speedY + d.phase) * d.amplitude * size.height;
      final center = Offset(
        d.anchor.dx * size.width + dx,
        d.anchor.dy * size.height + dy,
      );
      final paint = Paint()
        ..color = doodleColor.withValues(alpha: d.opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = d.strokeWidth
        ..strokeCap = StrokeCap.round;

      switch (d.shape) {
        case _DoodleShape.star:
          canvas.drawPath(_starPath(center, d.size), paint);
          break;
        case _DoodleShape.squiggle:
          canvas.drawPath(_squigglePath(center, d.size), paint);
          break;
        case _DoodleShape.ring:
          canvas.drawCircle(center, d.size / 2, paint);
          break;
        case _DoodleShape.cross:
          canvas.drawPath(_crossPath(center, d.size), paint);
          break;
        case _DoodleShape.wave:
          canvas.drawPath(_wavePath(center, d.size), paint);
          break;
      }
    }
  }

  void _paintRipples(Canvas canvas, Size size) {
    final maxRadius = size.longestSide * 0.55;
    for (final r in ripples) {
      final value = Curves.easeOut.transform(r.controller.value);
      final radius = 6 + value * maxRadius;
      final opacity = (1 - value).clamp(0.0, 1.0) * 0.35;

      final ringPaint = Paint()
        ..color = rippleColor.withValues(alpha: opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2;
      canvas.drawCircle(r.position, radius, ringPaint);

      final innerPaint = Paint()
        ..color = rippleColor.withValues(alpha: opacity * 0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2;
      canvas.drawCircle(r.position, radius * 0.6, innerPaint);
    }
  }

  Path _starPath(Offset center, double size) {
    final path = Path();
    const points = 5;
    final outerR = size / 2;
    final innerR = outerR / 2.4;
    for (int i = 0; i < points * 2; i++) {
      final radius = i.isEven ? outerR : innerR;
      final angle = (math.pi / points) * i - math.pi / 2;
      final point = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    path.close();
    return path;
  }

  Path _squigglePath(Offset center, double size) {
    final path = Path();
    final left = center.dx - size / 2;
    final top = center.dy;
    path.moveTo(left, top);
    path.cubicTo(
      left + size * 0.25,
      top - size * 0.5,
      left + size * 0.5,
      top + size * 0.5,
      left + size * 0.75,
      top,
    );
    path.cubicTo(
      left + size * 0.9,
      top - size * 0.25,
      left + size,
      top,
      left + size,
      top,
    );
    return path;
  }

  Path _crossPath(Offset center, double size) {
    final path = Path();
    final half = size / 2;
    path.moveTo(center.dx - half, center.dy - half);
    path.lineTo(center.dx + half, center.dy + half);
    path.moveTo(center.dx + half, center.dy - half);
    path.lineTo(center.dx - half, center.dy + half);
    return path;
  }

  Path _wavePath(Offset center, double size) {
    final path = Path();
    final left = center.dx - size / 2;
    path.moveTo(left, center.dy);
    for (int i = 0; i <= 3; i++) {
      final x = left + size * (i / 3);
      final y = center.dy + (i.isEven ? -size * 0.18 : size * 0.18);
      path.quadraticBezierTo(left + size * ((i - 0.5) / 3), center.dy, x, y);
    }
    return path;
  }

  @override
  bool shouldRepaint(covariant _DoodleRipplePainter oldDelegate) => true;
}
