import 'package:flutter/material.dart'; // Wajib untuk ValueNotifier
import 'http_service.dart';

class BookmarkService {
  /// Notifier untuk memberitahu halaman lain (seperti BookmarkPage) 
  /// agar melakukan refresh data secara otomatis saat terjadi perubahan.
  static ValueNotifier<int> refreshNotifier = ValueNotifier(0);

  /// Mengambil daftar bookmark milik user yang sedang login.
  /// Backend mengembalikan: { "data": [...] }
  static Future<List<dynamic>> getAll() async {
    try {
      final res = await HttpService.get('/bookmark/me');
      
      // Memeriksa apakah response tidak null dan memiliki key 'data'
      if (res != null && res['data'] != null) {
        return res['data'] as List<dynamic>;
      }
      return [];
    } catch (e) {
      debugPrint("Error getAll Bookmark: $e");
      return [];
    }
  }

  /// Fungsi Toggle Bookmark (Tambah jika belum ada, Hapus jika sudah ada).
  /// Mengirim payload: { "bacaan_id": 123 }
  /// Return true jika request berhasil.
  static Future<bool> toggleBookmark(int bacaanId) async {
    try {
      final res = await HttpService.post('/bookmark', {'bacaan_id': bacaanId});
      
      if (res != null) {
        // Memicu refresh otomatis pada halaman yang mendengarkan
        refreshNotifier.value++; 
        return true;
      }
      return false;
    } catch (e) {
      debugPrint("Error toggleBookmark: $e");
      return false;
    }
  }

  /// Fungsi Hapus Bookmark berdasarkan ID Bacaan.
  /// Memanggil endpoint DELETE: /bookmark/:bacaanId
  /// Return true jika berhasil dihapus.
  static Future<bool> delete(int bacaanId) async {
    try {
      final res = await HttpService.delete('/bookmark/$bacaanId');
      
      if (res != null) {
        // Memicu refresh otomatis pada halaman yang mendengarkan
        refreshNotifier.value++;
        return true;
      }
      return false;
    } catch (e) {
      debugPrint("Error delete Bookmark: $e");
      return false;
    }
  }
}