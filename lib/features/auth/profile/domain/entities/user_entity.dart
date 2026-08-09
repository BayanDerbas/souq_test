import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final int? id;
  final String? email;
  final String? username;
  final String? password;
  final String? phone;
  final String? firstname;
  final String? lastname;
  final String? city;

  const UserEntity({
    this.id,
    this.email,
    this.username,
    this.password,
    this.phone,
    this.firstname,
    this.lastname,
    this.city,
  });

  @override
  List<Object?> get props =>
      [id, email, username, password, phone, firstname, lastname, city];
}