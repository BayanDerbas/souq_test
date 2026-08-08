import 'package:dartz/dartz.dart';
import '../../../../../../core/networks/failures.dart';
import '../entities/signup_entity.dart';
import '../repositories/signup_repository.dart';

class SignupUseCase {
  final SignupRepository repository;

  SignupUseCase(this.repository);

  Future<Either<Failures, SignupEntity>> call({
    required String username,
    required String email,
    required String password,
  }) {
    return repository.signup(
      username: username,
      email: email,
      password: password,
    );
  }
}