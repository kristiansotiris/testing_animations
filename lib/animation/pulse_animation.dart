// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class PulseAnimation extends StatefulWidget {
  const PulseAnimation({super.key});

  @override
  State<StatefulWidget> createState() {
    return _PulseAnimationState();
  }
}

class _PulseAnimationState extends State<PulseAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(_controller);

    _controller.repeat();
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
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: Colors.red.shade200,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.red.withOpacity(_scaleAnimation.value - 0.5),
                  blurRadius: 30 * _scaleAnimation.value,
                  spreadRadius: 10,
                ),
              ],
            ),
            child: Icon(
              Icons.favorite_border_outlined,
              size: 30,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }
}
