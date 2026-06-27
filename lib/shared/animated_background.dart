import 'dart:math' as math;

import 'package:flutter/material.dart';

class AnimatedBackground extends StatefulWidget {
  const AnimatedBackground({super.key});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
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
      builder: (context, _) {
        final t = _controller.value * math.pi * 2;
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(math.sin(t) * 0.8, -1),
              end: Alignment(-math.cos(t) * 0.7, 1),
              colors: const [
                Color(0xFF111827),
                Color(0xFF0F766E),
                Color(0xFF7C3AED),
                Color(0xFFFB7185),
              ],
            ),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _Blob(
                size: 260,
                color: const Color(0xAA22D3EE),
                x: 0.18 + math.sin(t) * 0.08,
                y: 0.18 + math.cos(t * 0.8) * 0.08,
              ),
              _Blob(
                size: 330,
                color: const Color(0x88FBBF24),
                x: 0.78 + math.cos(t * 0.7) * 0.08,
                y: 0.32 + math.sin(t) * 0.08,
              ),
              _Blob(
                size: 300,
                color: const Color(0x889F7AEA),
                x: 0.52 + math.sin(t * 0.65) * 0.12,
                y: 0.78 + math.cos(t * 0.9) * 0.08,
              ),
              Container(color: Colors.black.withValues(alpha: 0.16)),
            ],
          ),
        );
      },
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({
    required this.size,
    required this.color,
    required this.x,
    required this.y,
  });

  final double size;
  final Color color;
  final double x;
  final double y;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment(x.clamp(0, 1) * 2 - 1, y.clamp(0, 1) * 2 - 1),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          boxShadow: [
            BoxShadow(color: color, blurRadius: 80, spreadRadius: 28),
          ],
        ),
      ),
    );
  }
}
