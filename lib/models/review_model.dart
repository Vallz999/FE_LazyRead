class ReviewModel {
  final int reviewId;
  final String username;
  final int rating;
  final String komentar;
  final DateTime tanggalReview;

  ReviewModel({
    required this.reviewId,
    required this.username,
    required this.rating,
    required this.komentar,
    required this.tanggalReview,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      reviewId: json['review_id'] ?? 0,
      username: json['user']?['username'] ?? 'User',
      rating: json['rating'] ?? 0,
      komentar: json['komentar'] ?? '',
      tanggalReview: DateTime.parse(json['tanggal_review']),
    );
  }
}