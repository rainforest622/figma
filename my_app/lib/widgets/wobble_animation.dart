import 'package:flutter/material.dart';
import 'dart:math';

class WobbleAnimation extends StatefulWidget {
  final Widget child;
  const WobbleAnimation({super.key, required this.child});

  @override
  State<WobbleAnimation> createState() => _WobbleAnimationState();
}

class _WobbleAnimationState extends State<WobbleAnimation> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      // Start at the middle point (0.5) which corresponds to 0 rotation
      value: 0.5,
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    // Tween from a negative to a positive angle
    _animation = Tween<double>(begin: -pi / 90, end: pi / 90).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (event) {
        // When mouse enters, start the repeating animation
        _controller.repeat(reverse: true);
      },
      onExit: (event) {
        // When mouse leaves, stop and animate back to the center (0 rotation)
        _controller.stop();
        _controller.animateTo(0.5, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      },
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return Transform.rotate(
            angle: _animation.value,
            child: widget.child,
          );
        },
      ),
    );
  }
}
