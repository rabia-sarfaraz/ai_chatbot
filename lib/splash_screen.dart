import 'package:flutter/material.dart';
import 'widgets/animated_text.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final List<String> features = [
    "Welcome to the Chatbot - AI Generator",
    "Text → 3D Image",
    "Text → 2D Image",
    "Text → Video (placeholder)",
    "Image → Object Detection"
  ];
  int index = 0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 800), cycle);
  }

  void cycle() {
    if (!mounted) return;
    setState(() => index = (index + 1) % features.length);
    Future.delayed(const Duration(seconds: 2), () {
      if (index == features.length - 1) {
        Navigator.pushReplacementNamed(context, "/home");
      } else {
        cycle();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              colors: [Color(0xFF0F2027), Color(0xFF2C5364)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
        ),
        child: Center(
          child: AnimatedGradientBox(text: features[index]),
        ),
      ),
    );
  }
}

class AnimatedGradientBox extends StatelessWidget {
  final String text;
  const AnimatedGradientBox({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)]),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 8))
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.smart_toy, size: 64, color: Colors.white),
          const SizedBox(height: 12),
          AnimatedGradientText(text: text, fontSize: 20),
        ],
      ),
    );
  }
}
