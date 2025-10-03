import 'dart:io';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_cube/flutter_cube.dart';
import 'package:image_picker/image_picker.dart';

import '../services/ocr_service.dart';
import '../services/video_service.dart';
import '../services/animation_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  String _response = "";
  Widget? _animationWidget;

  /// Handle Text Send
  void _handleSend() {
    String input = _controller.text.toLowerCase();
    setState(() {
      _response = "You: $input";
    });

    // ✅ Animation Service handle
    if (input.contains("happy") ||
        input.contains("sad") ||
        input.contains("3d")) {
      setState(() {
        _animationWidget = AnimationService.getAnimation(input);
      });
    }
    // ✅ Video service (dummy example)
    else if (input.contains("video")) {
      VideoService.generateVideo("a cat running").then((videoUrl) {
        setState(() {
          _response = "Generated Video: $videoUrl";
          _animationWidget = null;
        });
      });
    }

    _controller.clear();
  }

  /// ✅ Pick Image + OCR
  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      String extractedText = await OCRService.extractText(image.path);
      setState(() {
        _response = "📝 Extracted text: $extractedText";
        _animationWidget = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Chatbot")),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child:
                  _animationWidget ??
                  Text(_response, style: const TextStyle(fontSize: 16)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                // ✅ Input box
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Type something...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                // ✅ Image Upload Button (OCR)
                IconButton(
                  icon: const Icon(Icons.image, color: Colors.green),
                  onPressed: _pickImage,
                ),
                // ✅ Send Button
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.blue),
                  onPressed: _handleSend,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
