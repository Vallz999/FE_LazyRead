import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthStorage {
  // 1. Simpan Token, Role, dan Data User saat Login
  static Future<void> saveToken(String token, Map user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
    await prefs.setString('role', user['role'] ?? 'MEMBER');
    // Menyimpan data user lengkap dalam bentuk JSON string
    await prefs.setString('user', jsonEncode(user));
  }

  // 2. Fungsi Baru: Update data user saja (digunakan saat Sync Profile atau Edit Profile)
  static Future<void> saveUser(Map user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user', jsonEncode(user));
    // Update role juga jika ada perubahan
    if (user['role'] != null) {
      await prefs.setString('role', user['role']);
    }
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  static Future<String?> getRole() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('role');
  }

  static Future<Map<String, dynamic>?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('user');
    if (data != null) {
      return Map<String, dynamic>.from(jsonDecode(data));
    }
    return null;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}