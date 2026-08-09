class LoginSessionLocalModel {
  final String username;
  final bool isLocalAccount;

  const LoginSessionLocalModel({
    required this.username,
    required this.isLocalAccount,
  });

  factory LoginSessionLocalModel.fromJson(Map<String, dynamic> json) {
    return LoginSessionLocalModel(
      username: json['username'] as String,
      isLocalAccount: json['isLocalAccount'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'username': username,
        'isLocalAccount': isLocalAccount,
      };
}