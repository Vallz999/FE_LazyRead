import 'http_service.dart';

class UserService {
  // Mengambil data user saat ini dari backend
  static Future<Map<String, dynamic>> getProfile() async {
    try {
      final res = await HttpService.get('/user/profile');
      return res['data'] ?? res;
    } catch (e) {
      throw Exception("Gagal mengambil data profil: $e");
    }
  }

  // PERBAIKAN: Fungsi Update mengembalikan data user terbaru
  static Future<Map<String, dynamic>> updateProfile(String username) async {
    try {
      final res = await HttpService.put('/user/update', {'username': username});
      // Mengembalikan field 'data' dari respon backend
      return res['data'] ?? res;
    } catch (e) {
      throw Exception("Gagal update profil: $e");
    }
  }
}