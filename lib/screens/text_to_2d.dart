import 'package:flutter/material.dart';
import '../services/ai_service.dart';
import 'package:cached_network_image/cached_network_image.dart';

class TextTo2D extends StatefulWidget {
  const TextTo2D({super.key});

  @override
  State<TextTo2D> createState() => _TextTo2DState();
}

class _TextTo2DState extends State<TextTo2D> {
  final TextEditingController _controller = TextEditingController();
  String imageUrl = "";
  bool loading = false;

  void generate() async {
    final prompt = _controller.text.trim();
    if (prompt.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Please enter a prompt")));
      return;
    }
    setState(() {
      loading = true;
      imageUrl = "";
    });
    try {
      final url = await AIService.textTo2D(prompt);
      setState(() {
        imageUrl = url;
      });
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }
    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Text → 2D Image")),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              colors: [Color(0xFFe0c3fc), Color(0xFF8ec5fc)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
        ),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText:
                    "Describe an image (e.g. 'a red fox in snow, cinematic')",
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: loading ? null : generate,
              child: loading
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 2))
                  : const Text("Generate Image"),
            ),
            const SizedBox(height: 16),
            if (loading) const CircularProgressIndicator(),
            if (!loading && imageUrl.isNotEmpty)
              Expanded(
                child: Center(
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    placeholder: (context, url) =>
                        const CircularProgressIndicator(),
                    errorWidget: (context, url, error) => Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.broken_image,
                            size: 48, color: Colors.red),
                        const SizedBox(height: 8),
                        const Text("Failed to load generated image",
                            textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
