import 'package:flutter/material.dart';

class WaffarAnimatedLogo extends StatefulWidget {
  final double size;
  const WaffarAnimatedLogo({super.key, this.size = 200});

  @override
  State<WaffarAnimatedLogo> createState() => _WaffarAnimatedLogoState();
}

class _WaffarAnimatedLogoState extends State<WaffarAnimatedLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _circleAnimation;
  late final Animation<double> _textRevealAnimation;
  late final Animation<double> _dotAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    _circleAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
    );

    _textRevealAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.4, 0.85, curve: Curves.easeInOut),
    );

    _dotAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.8, 1.0, curve: Curves.elasticOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double scale = widget.size / 200.0;

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 1. The Text "وفر" (Standard readable system font)
          Positioned(
            right: 60 * scale, // Adjusted so 'و' and 'ف' are inside, and 'ر' extends outside
            top: 68 * scale,
            child: AnimatedBuilder(
              animation: _textRevealAnimation,
              builder: (context, child) {
                return ClipRect(
                  child: Align(
                    alignment: Alignment.centerRight, // Reveal from right to left (RTL)
                    widthFactor: _textRevealAnimation.value,
                    child: Text(
                      "وٯر", // Standard font with Arabic dotless feh to remove the inner dot
                      style: TextStyle(
                        fontSize: 58 * scale,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        fontFamily: 'IBM Plex Sans Arabic',
                        height: 1.0,
                        letterSpacing: 10.0 * scale,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // 2. The Circle Border (draws itself clockwise)
          AnimatedBuilder(
            animation: _circleAnimation,
            builder: (context, child) {
              return CustomPaint(
                size: Size(widget.size, widget.size),
                painter: _CirclePainter(progress: _circleAnimation.value),
              );
            },
          ),

          // 3. The Dot above the circle
          Positioned(
            top: 25 * scale,
            left: 82 * scale,
            child: AnimatedBuilder(
              animation: _dotAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _dotAnimation.value,
                  child: Opacity(
                    opacity: _dotAnimation.value.clamp(0.0, 1.0),
                    child: Container(
                      width: 10 * scale,
                      height: 10 * scale,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CirclePainter extends CustomPainter {
  final double progress;
  _CirclePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 4.5 * (size.width / 200.0)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final center = Offset(105 * (size.width / 200.0), 100 * (size.height / 200.0));
    final radius = 55 * (size.width / 200.0);
    final rect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawArc(
      rect,
      -1.5, // Start from the top
      6.283 * progress,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _CirclePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
