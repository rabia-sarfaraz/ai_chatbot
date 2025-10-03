import 'package:flutter/material.dart';
import '../services/ai_service.dart';

class TextTo3D extends StatefulWidget {
  const TextTo3D({super.key});

  @override
  State<TextTo3D> createState() => _TextTo3DState();
}

class _TextTo3DState extends State<TextTo3D> {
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
      final res = await AIService.textTo3D(prompt);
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
      appBar: AppBar(title: const Text("Text → 3D (placeholder)")),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            TextField(
                controller: _controller,
                decoration: const InputDecoration(hintText: "Enter 3D prompt")),
            const SizedBox(height: 12),
            ElevatedButton(
                onPressed: generate, child: const Text("Generate 3D")),
            const SizedBox(height: 14),
            if (loading) const CircularProgressIndicator(),
            if (result.isNotEmpty) Text(result),
          ],
        ),
      ),
    );
  }
}
