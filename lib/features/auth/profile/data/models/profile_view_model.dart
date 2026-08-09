import 'package:equatable/equatable.dart';

class ProfileViewModel extends Equatable {
  final String name;
  final String username;
  final String email;
  final String password;
  final String? memberSince;
  final String? phone;

  const ProfileViewModel({
    required this.name,
    required this.username,
    required this.email,
    required this.password,
    this.memberSince,
    this.phone,
  });

  @override
  List<Object?> get props => [name,username, email, password, memberSince, phone];
}