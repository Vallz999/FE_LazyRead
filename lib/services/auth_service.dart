import 'http_service.dart';
import '../utils/auth_storage.dart';

class AuthService {
  /// LOGIN → return USER DATA
  static Future<Map<String, dynamic>?> login(
    String email,
    String password,
  ) async {
    try {
      final res = await HttpService.post('/auth/login', {
        'email': email,
        'password': password,
      });

      print("🔍 RESPON DARI BACKEND: $res");

      if (res == null || res['token'] == null || res['user'] == null) {
        return null;
      }

      final Map<String, dynamic> user = Map<String, dynamic>.from(res['user']);
      user['role'] = user['role'] ?? 'MEMBER';

      // Simpan Token dan Data User
      await AuthStorage.saveToken(res['token'], user);

      print("💾 USER DISIMPAN: $user");
      return user;
    } catch (e) {
      print("❌ ERROR DI AUTH SERVICE: $e");
      return null;
    }
  }

  /// REGISTER
  static Future<void> register(Map<String, dynamic> data) async {
    await HttpService.post('/auth/register', data);
  }

  /// LOGOUT
  static Future<void> logout() async {
    await AuthStorage.logout();
  }

  // --- TAMBAHKAN FUNGSI DI BAWAH INI ---

  /// GET PROFILE → Mengambil data user terbaru dari backend
  static Future<Map<String, dynamic>?> getProfile() async {
    try {
      // Pastikan endpoint di Express kamu adalah GET /auth/me atau GET /user/profile
      final res = await HttpService.get('/user/profile');

      if (res != null) {
        // Update data user di storage lokal agar selalu sinkron
        await AuthStorage.saveUser(res);
        return Map<String, dynamic>.from(res);
      }
      return null;
    } catch (e) {
      print("❌ GAGAL AMBIL PROFIL TERBARU: $e");
      return null;
    }
  }
  

  /// UPDATE PROFILE → Mengirim data user baru (username, dll) ke backend
  static Future<bool> updateProfile(Map<String, dynamic> data) async {
    try {
      // Pastikan endpoint di Express kamu adalah PUT /user/update atau /auth/update
      final res = await HttpService.put('/user/update', data);

      if (res != null) {
        // Jika backend mengirim balik data user yang sudah diupdate, simpan ke storage
        await AuthStorage.saveUser(Map<String, dynamic>.from(res['user'] ?? res));
        return true;
      }
      return false;
    } catch (e) {
      print("❌ GAGAL UPDATE PROFIL: $e");
      return false;
    }
  }
}