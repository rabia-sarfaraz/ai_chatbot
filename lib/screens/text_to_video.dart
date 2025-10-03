import 'package:flutter/material.dart';
import '../services/ai_service.dart';

class TextToVideo extends StatefulWidget {
  const TextToVideo({super.key});

  @override
  State<TextToVideo> createState() => _TextToVideoState();
}

class _TextToVideoState extends State<TextToVideo> {
  final TextEditingController _controller = TextEditingController();
  String result = "";
  bool loading = false;

  void generate() async {
    final prompt = _controller.text.trim();
    if (prompt.isEmpty) return;
    setState(() {
      loading = true;
      result = "";
    });
    try {
      final res = await AIService.textToVideo(prompt);
      setState(() => result = res);
    } catch (e) {
      setState(() => result = "Error: $e");
    }
    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Text → Video (placeholder)")),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            TextField(
                controller: _controller,
                decoration:
                    const InputDecoration(hintText: "Enter video prompt")),
            const SizedBox(height: 12),
            ElevatedButton(
                onPressed: generate, child: const Text("Generate Video")),
            const SizedBox(height: 14),
            if (loading) const CircularProgressIndicator(),
            if (result.isNotEmpty) SelectableText(result),
          ],
        ),
      ),
    );
  }
}
