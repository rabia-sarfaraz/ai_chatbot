import 'package:tesseract_ocr/tesseract_ocr.dart';

class OCRService {
  static Future<String> extractText(String imagePath) async {
    return await TesseractOcr.extractText(imagePath);
  }
}
