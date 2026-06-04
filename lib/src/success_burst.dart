import 'dart:math' as math;
import 'package:flutter/material.dart';

class SuccessBurst extends StatefulWidget {
  final Offset position;
  final Color color;

  const SuccessBurst({
    super.key,
    required this.position,
    this.color = Colors.green,
  });

  @override
  State<SuccessBurst> createState() => _SuccessBurstState();
}

class _SuccessBurstState extends State<SuccessBurst>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rippleAnimation;
  late Animation<double> _opacityAnimation;
  final List<Particle> _particles = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _rippleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _opacityAnimation = TweenSequence([
      TweenSequenceItem(tween: Tween<double>(begin: 0.0, end: 0.8), weight: 20),
      TweenSequenceItem(tween: Tween<double>(begin: 0.8, end: 0.0), weight: 80),
    ]).animate(_controller);

    // Create particles
    final random = math.Random();
    for (int i = 0; i < 12; i++) {
      _particles.add(Particle(
        angle: (i * 30) * math.pi / 180 + (random.nextDouble() * 0.2),
        distance: 20.0 + random.nextDouble() * 30.0,
        size: 2.0 + random.nextDouble() * 4.0,
      ));
    }

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: BurstPainter(
            position: widget.position,
            rippleProgress: _rippleAnimation.value,
            opacity: _opacityAnimation.value,
            particles: _particles,
            color: widget.color,
          ),
        );
      },
    );
  }
}

class Particle {
  final double angle;
  final double distance;
  final double size;

  Particle({required this.angle, required this.distance, required this.size});
}

class BurstPainter extends CustomPainter {
  final Offset position;
  final double rippleProgress;
  final double opacity;
  final List<Particle> particles;
  final Color color;

  BurstPainter({
    required this.position,
    required this.rippleProgress,
    required this.opacity,
    required this.particles,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // Draw ripple
    canvas.drawCircle(position, rippleProgress * 60, paint);

    // Draw particles
    final particlePaint = Paint()
      ..color = color.withOpacity(opacity)
      ..style = PaintingStyle.fill;

    for (var p in particles) {
      final double dist = p.distance * rippleProgress;
      final double px = position.dx + math.cos(p.angle) * dist;
      final double py = position.dy + math.sin(p.angle) * dist;
      canvas.drawCircle(Offset(px, py), p.size * (1 - rippleProgress * 0.5), particlePaint);
    }
  }

  @override
  bool shouldRepaint(covariant BurstPainter oldDelegate) => true;
}
