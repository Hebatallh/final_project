import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;

class PostureService {
  final String url = "http://10.0.2.2:5000/predict_posture";

  Future<Map<String, dynamic>?> sendImages(
      File front, File right, File left) async {
    try {
      var req = http.MultipartRequest("POST", Uri.parse(url));

      req.files.add(await http.MultipartFile.fromPath("front", front.path));
      req.files.add(await http.MultipartFile.fromPath("right", right.path));
      req.files.add(await http.MultipartFile.fromPath("left", left.path));

      final response = await req.send();
      final res = await http.Response.fromStream(response);

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return data;
      }

      return null;
    } catch (e) {
      print('PostureService Error: $e');
      return null;
    }
  }

  Future<Map<String, dynamic>?> analyzePosture(File image) async {
    try {
      var req = http.MultipartRequest("POST", Uri.parse("$url/analyze"));
      req.files.add(await http.MultipartFile.fromPath("image", image.path));

      final response = await req.send();
      final res = await http.Response.fromStream(response);

      if (res.statusCode == 200) {
        return jsonDecode(res.body);
      }
      return null;
    } catch (e) {
      print('Error analyzing posture: $e');
      return null;
    }
  }
}
