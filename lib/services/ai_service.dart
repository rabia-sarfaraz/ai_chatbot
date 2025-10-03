import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

/// !!! IMPORTANT: do not commit this file with keys to a public repo.
/// Replace these strings with env vars or use secure storage for production.

const String DEEPAI_API_KEY = "ec7cefa9-ed30-4260-abb6-4d534fe87c9c";
const String API_NINJAS_KEY = "DYJJJzNDYDDB/YUApdjCZA==0TRpuda35OwSbCIZ";

class AIService {
  /// Text -> 2D image using DeepAI text2img
  static Future<String> textTo2D(String prompt) async {
    final uri = Uri.parse("https://api.deepai.org/api/text2img");
    final resp = await http.post(
      uri,
      headers: {
        "api-key": DEEPAI_API_KEY,
        "Accept": "application/json",
      },
      body: {
        "text": prompt,
      },
    );

    if (resp.statusCode == 200) {
      final data = json.decode(resp.body);
      // DeepAI commonly returns 'output_url' with image link
      if (data is Map && data.containsKey('output_url')) {
        return data['output_url'] as String;
      } else {
        throw Exception("Unexpected response from DeepAI: ${resp.body}");
      }
    } else {
      throw Exception("DeepAI error: ${resp.statusCode} ${resp.body}");
    }
  }

  /// Image -> names using API Ninjas object detection
  /// We will POST the image bytes directly (multipart).
  static Future<List<String>> imageToName(String filePath) async {
    final uri = Uri.parse("https://api.api-ninjas.com/v1/objectdetection");
    final request = http.MultipartRequest("POST", uri);
    request.headers['X-Api-Key'] = API_NINJAS_KEY;

    final bytes = await File(filePath).readAsBytes();
    request.files.add(
        http.MultipartFile.fromBytes('image', bytes, filename: 'upload.jpg'));

    final streamed = await request.send();
    final resp = await http.Response.fromStream(streamed);

    if (resp.statusCode == 200) {
      final data = json.decode(resp.body);
      // API-Ninjas returns a list of detected objects, each with 'name' & 'confidence'
      List<String> names = [];
      if (data is List) {
        for (var obj in data) {
          if (obj is Map && obj.containsKey('name')) {
            names.add(obj['name'].toString());
          }
        }
      }
      return names;
    } else {
      throw Exception(
          "Object detection failed: ${resp.statusCode} ${resp.body}");
    }
  }

  /// Placeholder functions for 3D & video (no reliable free API available)
  static Future<String> textTo3D(String prompt) async {
    await Future.delayed(const Duration(seconds: 1));
    return "3D generation not available in free tier. Prompt received: $prompt";
  }

  static Future<String> textToVideo(String prompt) async {
    await Future.delayed(const Duration(seconds: 1));
    return "Video generation not available in free tier. Prompt received: $prompt";
  }
}
