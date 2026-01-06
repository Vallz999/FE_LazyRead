import 'http_service.dart';
import '../models/review_model.dart';

class ReviewService {
  static Future<List<ReviewModel>> getByBacaan(int bacaanId) async {
    try {
      final res = await HttpService.get('/review/$bacaanId');
      final List data = res as List;
      return data.map((json) => ReviewModel.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  static Future<bool> postReview(int bacaanId, int rating, String komentar) async {
    try {
      await HttpService.post('/review', {
        'bacaan_id': bacaanId,
        'rating': rating,
        'komentar': komentar
      });
      return true;
    } catch (e) {
      return false;
    }
  }
}