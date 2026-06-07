import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;

class PostureService {
  // 🔥 تأكد من أن الرابط ينتهي بـ /analyze
  final String url = "http://10.0.2.2:5000/predict_posture/analyze";

  Future<Map<String, dynamic>?> sendImages(
    File front,
    File right,
    File left,
  ) async {
    try {
      var req = http.MultipartRequest("POST", Uri.parse(url));

      req.files.add(await http.MultipartFile.fromPath("front", front.path));
      req.files.add(await http.MultipartFile.fromPath("right", right.path));
      req.files.add(await http.MultipartFile.fromPath("left", left.path));

      // ✅ تعيين المهلة الزمنية هنا (لا يمكن تعيينها مباشرة على `req`)
      // 🔥 الطريقة الصحيحة: استخدم timeout() بعد send()
      final streamedResponse = await req.send().timeout(
        const Duration(seconds: 120),
      );

      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }

      return null;
    } catch (e) {
      print('PostureService Error: $e');
      return null;
    }
  }
}