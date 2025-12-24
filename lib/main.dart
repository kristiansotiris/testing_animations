import 'package:flutter/material.dart';
// import 'package:testing_animations/animation/animation_screen.dart';
// import 'package:testing_animations/animation/loading_animation.dart';
import 'package:testing_animations/animation/pulse_animation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: PulseAnimation());
  }
}
