import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/ai_service.dart';

class ImageToName extends StatefulWidget {
  const ImageToName({super.key});

  @override
  State<ImageToName> createState() => _ImageToNameState();
}

class _ImageToNameState extends State<ImageToName> {
  File? _image;
  List<String> names = [];
  bool loading = false;
  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    setState(() {
      _image = File(picked.path);
      names = [];
      loading = true;
    });

    try {
      final detected = await AIService.imageToName(picked.path);
      setState(() => names = detected);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Detection error: $e")));
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Image → Object Detection")),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            ElevatedButton(
                onPressed: pickImage, child: const Text("Upload Image")),
            const SizedBox(height: 12),
            if (_image != null) Image.file(_image!, height: 200),
            const SizedBox(height: 12),
            if (loading) const CircularProgressIndicator(),
            if (!loading && names.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: names
                    .map((n) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Text("• $n",
                              style: const TextStyle(fontSize: 16)),
                        ))
                    .toList(),
              ),
            if (!loading && names.isEmpty && _image != null)
              const Text("No objects detected or API returned empty result."),
          ],
        ),
      ),
    );
  }
}
