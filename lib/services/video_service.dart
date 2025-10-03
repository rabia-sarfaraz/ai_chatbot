import 'dart:convert';
import 'package:http/http.dart' as http;

class VideoService {
  static Future<String> generateVideo(String prompt) async {
    final response = await http.post(
      Uri.parse(
        "https://api-inference.huggingface.co/models/damo-vilab/modelscope-damo-text-to-video",
      ),
      headers: {"Authorization": "Bearer YOUR_FREE_HF_API_KEY"},
      body: jsonEncode({"inputs": prompt}),
    );

    if (response.statusCode == 200) {
      return "Video generated successfully!";
    } else {
      return "Error generating video: ${response.body}";
    }
  }
}
