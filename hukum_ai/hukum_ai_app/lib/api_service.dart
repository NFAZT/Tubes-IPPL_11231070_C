import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:8000';

  
  Future<String> askTrafficLaw(String question, String username) async {
    final url = Uri.parse('$baseUrl/ask-traffic-law');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'question': question, 'username': username}), // Menambahkan username
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return data['answer'] as String? ?? 'Jawaban kosong dari server.';
    } else {
      throw Exception('Gagal menghubungi server: ${response.statusCode}');
    }
  }

  // mengambil riwayat percakapan berdasarkan username
  Future<List<Map<String, dynamic>>> getChatHistory(String username) async {
    final url = Uri.parse('$baseUrl/chat-history/$username');
    final response = await http.get(
      url,
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return List<Map<String, dynamic>>.from(data['chat_history']);
    } else {
      throw Exception('Gagal mengambil riwayat chat: ${response.statusCode}');
    }
  }
}
