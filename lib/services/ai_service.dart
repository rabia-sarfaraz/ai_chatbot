import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

/// Put your API keys here (OR better: load from secure storage / build-time env)
const String DEEPAI_API_KEY = "REPLACE_WITH_DEEPAI_KEY";
const String API_NINJAS_KEY = "REPLACE_WITH_API_NINJAS_KEY";

class AIService {
  // Text -> 2D image using DeepAI text2img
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
      // DeepAI returns 'output_url' or 'id' depending on endpoint; typical is 'output_url'
      if (data is Map && data.containsKey('output_url')) {
        return data['output_url'] as String;
      } else if (data is Map && data.containsKey('id')) {
        // fallback - construct link if needed
        return data['id'].toString();
      } else {
        throw Exception("Unexpected response from DeepAI: ${resp.body}");
      }
    } else {
      throw Exception("DeepAI error: ${resp.statusCode} ${resp.body}");
    }
  }

  // Text -> 3D (placeholder) — no reliable free API available currently
  static Future<String> textTo3D(String prompt) async {
    // If you later obtain a 3D model generation API, integrate here.
    // For now return a friendly message to show UI behavior:
    await Future.delayed(const Duration(seconds: 1));
    return "3D generation not available in free tier. Received prompt: $prompt";
  }

  // Text -> Video (placeholder)
  static Future<String> textToVideo(String prompt) async {
    // No stable free text->video API currently. If you get a trial key (Clipdrop or Runway),
    // integrate their endpoint here. For now return a friendly message.
    await Future.delayed(const Duration(seconds: 1));
    return "Video generation not available for free. Prompt received: $prompt";
  }

  // Image -> Object names using API Ninjas object detection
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
      // data is expected to be list of objects with 'name'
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
}
