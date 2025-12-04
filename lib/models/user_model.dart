class UserModel {
  final int id;
  final String name;
  final String username;
  final String email;

  UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
  });

// user_model.dart (Perbaikan 2: Memberikan nilai default)
factory UserModel.fromJson(Map<String, dynamic> json) {
 return UserModel(
id: json['id'] as int? ?? 0, // Misal default 0 jika null
name: json['name'] as String? ?? '', // JIKA NULL, ganti dengan ''
username: json['username'] as String? ?? '', // JIKA NULL, ganti dengan ''
email: json['email'] as String? ?? '', // JIKA NULL, ganti dengan ''
);
}
}