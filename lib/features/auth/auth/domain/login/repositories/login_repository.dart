import 'package:dartz/dartz.dart';
import '../../../../../../core/networks/failures.dart';
import '../entities/login_entity.dart';

abstract class LoginRepository {
  Future<Either<Failures, LoginEntity>> login({
    required String username,
    required String password,
  });
}