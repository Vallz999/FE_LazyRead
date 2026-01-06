class UserModel {
  final int userId;
  final String username;
  final String email;
  final String role; // Akan berisi 'ADMIN', 'MEMBER', atau 'GUEST'

  UserModel({
    required this.userId,
    required this.username,
    required this.email,
    required this.role,
  });

  // Factory untuk menangani data dari API (JSON -> Object)
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['user_id'] ?? 0,
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? 'MEMBER', // Default ke MEMBER jika null
    );
  }

  // Method untuk mengubah Object kembali ke JSON (Object -> JSON)
  // Sangat berguna saat melakukan update profile atau login
  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'username': username,
      'email': email,
      'role': role,
    };
  }
}