import 'package:flutter/material.dart';

class AnimatedGradientText extends StatefulWidget {
  final String text;
  final double fontSize;
  const AnimatedGradientText(
      {super.key, required this.text, this.fontSize = 28});

  @override
  State<AnimatedGradientText> createState() => _AnimatedGradientTextState();
}

class _AnimatedGradientTextState extends State<AnimatedGradientText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 3))
          ..repeat();
    _anim = Tween(begin: 0.0, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (context, child) {
        final stops = [
          (_anim.value - 0.2).clamp(0.0, 1.0),
          _anim.value.clamp(0.0, 1.0),
          (_anim.value + 0.2).clamp(0.0, 1.0)
        ];
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              colors: const [
                Color(0xFFff6a00),
                Color(0xFFee0979),
                Color(0xFF6a11cb)
              ],
              stops: stops,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ).createShader(bounds);
          },
          child: Text(
            widget.text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: widget.fontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white, // will be masked by shader
              shadows: const [
                BoxShadow(
                    blurRadius: 8, color: Colors.black26, offset: Offset(0, 3))
              ],
            ),
          ),
        );
      },
    );
  }
}
