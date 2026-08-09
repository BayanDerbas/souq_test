import 'package:dartz/dartz.dart';
import '../../../../../core/networks/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/users_repository.dart';

class GetAllUsersUseCase {
  final UsersRepository repository;

  GetAllUsersUseCase(this.repository);

  Future<Either<Failures, List<UserEntity>>> call({
    bool forceRefresh = false,
  }) {
    return repository.getAllUsers(forceRefresh: forceRefresh);
  }
}