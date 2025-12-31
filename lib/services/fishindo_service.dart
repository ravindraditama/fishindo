import 'dart:convert';
import 'package:http/http.dart' as http;

class FishindoService {
  static const String baseUrl = 'http://YOUR_LARAVEL_URL/api';

  static Future<void> saveFish(Map<String, dynamic> data) async {
    final url = Uri.parse('$baseUrl/fishindo');
    final response = await http.post(url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data));

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Gagal kirim data: ${response.body}');
    }
  }
}
