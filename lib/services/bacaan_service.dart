import 'http_service.dart';
import '../models/bacaan_model.dart'; // Pastikan path import benar

class BacaanService {
  // Mengembalikan List of BacaanModel agar di UI lebih mudah diolah
  static Future<List<BacaanModel>> getAll() async {
    try {
      final res = await HttpService.get('/bacaan');

      // Cek apakah res itu Map (berisi key 'data') atau langsung List
      List<dynamic> data;
      if (res is Map && res['data'] != null) {
        data = res['data'];
      } else if (res is List) {
        data = res;
      } else {
        return [];
      }

      return data.map((json) => BacaanModel.fromJson(json)).toList();
    } catch (e) {
      print("Error getAll: $e");
      return [];
    }
  }

  // Menggunakan Map<String, dynamic> agar lebih spesifik
  static Future<bool> create(Map<String, dynamic> data) async {
    try {
      await HttpService.post('/bacaan', data);
      return true;
    } catch (e) {
      print("Error create: $e");
      return false;
    }
  }

  static Future<bool> update(int id, Map<String, dynamic> data) async {
    try {
      await HttpService.put('/bacaan/$id', data);
      return true;
    } catch (e) {
      print("Error update: $e");
      return false;
    }
  }

  static Future<bool> delete(int id) async {
    try {
      await HttpService.delete('/bacaan/$id');
      return true;
    } catch (e) {
      print("Error delete: $e");
      return false;
    }
  }

  // Mengembalikan Object BacaanModel, bukan Map lagi
  static Future<BacaanModel?> getById(int id) async {
    try {
      final res = await HttpService.get('/bacaan/$id');
      if (res != null) {
        return BacaanModel.fromJson(res as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print("Error getById: $e");
      return null;
    }
  }
}
