import 'dart:math';

import 'package:flutter/material.dart';

class FlipAnimation extends StatefulWidget {
  const FlipAnimation({
    super.key,
    required this.frontChild,
    required this.backChild,
  });

  final Widget frontChild;
  final Widget backChild;

  @override
  State<FlipAnimation> createState() => _FlipAnimationState();
}

class _FlipAnimationState extends State<FlipAnimation>
    with SingleTickerProviderStateMixin {
  bool isFlipped = false;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
      reverseDuration: const Duration(milliseconds: 600),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void toggleFlip() {
    if (isFlipped) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    isFlipped = !isFlipped;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: toggleFlip,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final angle = _controller.value * pi;
          return Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            alignment: Alignment.center,
            child: angle < pi / 2
                ? widget.frontChild
                : Transform.flip(flipX: true, child: widget.backChild),
          );
        },
      ),
    );
  }
}
