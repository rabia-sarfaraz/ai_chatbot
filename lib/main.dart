import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'home_screen.dart';
import 'screens/text_to_3d.dart';
import 'screens/text_to_2d.dart';
import 'screens/text_to_video.dart';
import 'screens/image_to_name.dart';

void main() {
  runApp(const AIChatbotApp());
}

class AIChatbotApp extends StatelessWidget {
  const AIChatbotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Chatbot',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      initialRoute: "/",
      routes: {
        "/": (context) => const SplashScreen(),
        "/home": (context) => const HomeScreen(),
        "/3d": (context) => const TextTo3D(),
        "/2d": (context) => const TextTo2D(),
        "/video": (context) => const TextToVideo(),
        "/image": (context) => const ImageToName(),
      },
    );
  }
}
