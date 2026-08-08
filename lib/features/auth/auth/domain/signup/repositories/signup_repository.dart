import 'package:dartz/dartz.dart';
import '../../../../../../core/networks/failures.dart';
import '../entities/signup_entity.dart';

abstract class SignupRepository {
  Future<Either<Failures, SignupEntity>> signup({
    required String username,
    required String email,
    required String password,
  });
}