class UserProfileLocalModel {
  final String id;
  final String username;
  final String email;
  final String password;
  final String joinedAt;

  const UserProfileLocalModel({
    required this.id,
    required this.username,
    required this.email,
    required this.password,
    required this.joinedAt,
  });

  factory UserProfileLocalModel.fromJson(Map<String, dynamic> json) {
    return UserProfileLocalModel(
      id: json['id'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      joinedAt: json['joinedAt'] as String? ?? DateTime.now().toIso8601String(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'username': username,
        'email': email,
        'password': password,
        'joinedAt': joinedAt,
      };
}