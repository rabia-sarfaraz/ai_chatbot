import 'package:flutter/material.dart';

class AnimationWidget extends StatelessWidget {
  final Widget animation;

  const AnimationWidget({super.key, required this.animation});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: 250, child: Center(child: animation));
  }
}
