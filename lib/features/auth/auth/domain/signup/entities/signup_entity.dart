import 'package:equatable/equatable.dart';

class SignupEntity extends Equatable {
  final int? id;
  final String? username;
  final String? email;

  const SignupEntity({this.id, this.username, this.email});

  @override
  List<Object?> get props => [id, username, email];
}