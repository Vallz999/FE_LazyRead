import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../utils/auth_storage.dart'; // Sesuaikan dengan nama file storage kamu

class HistoryService {
  // Fungsi Helper untuk mendapatkan header secara dinamis
  static Future<Map<String, String>> _getHeaders() async {
    final token = await AuthStorage.getToken(); // Ambil token dari storage
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token', // Format standar JWT Auth
    };
  }

  static Future<List<dynamic>> getHistory() async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse("${ApiConfig.baseUrl}/history"),
      headers: headers,
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Gagal memuat history: ${response.statusCode}");
    }
  }

  static Future<void> addHistory(int bacaanId) async {
    final headers = await _getHeaders();
    final response = await http.post(
      Uri.parse("${ApiConfig.baseUrl}/history"),
      headers: headers,
      body: jsonEncode({
        "bacaan_id": bacaanId,
        "durasi_baca": 0 // Bisa diset 0 atau durasi nyata jika ada logic-nya
      }),
    );
    
    if (response.statusCode != 201) {
      print("Gagal menambah history: ${response.body}");
    }
  }
}