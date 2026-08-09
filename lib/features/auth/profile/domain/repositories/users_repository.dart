import 'package:dartz/dartz.dart';
import '../../../../../core/networks/failures.dart';
import '../entities/user_entity.dart';

abstract class UsersRepository {
  Future<Either<Failures, List<UserEntity>>> getAllUsers({
    bool forceRefresh,
  });
}