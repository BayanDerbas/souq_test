import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../../core/networks/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/users_repository.dart';
import '../data_services/users_service.dart';

class UsersRepositoryImpl implements UsersRepository {
  final UsersService usersService;
  UsersRepositoryImpl(this.usersService);

  static List<UserEntity>? _cachedUsers;

  @override
  Future<Either<Failures, List<UserEntity>>> getAllUsers({
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh && _cachedUsers != null) {
      return Right(_cachedUsers!);
    }
    try {
      final response = await usersService.getAllUsers();
      final entities = response.map((e) => e.toEntity()).toList();
      _cachedUsers = entities;
      return Right(entities);
    } on DioException catch (e, stackTrace) {
      log(
        'UsersRepositoryImpl.getAllUsers failed (Dio)',
        error: e,
        stackTrace: stackTrace,
        name: 'UsersRepository',
      );
      return Left(Failures.fromDioError(e));
    } catch (e, stackTrace) {
      log(
        'UsersRepositoryImpl.getAllUsers failed (unexpected)',
        error: e,
        stackTrace: stackTrace,
        name: 'UsersRepository',
      );
      return Left(Failures('تعذر تحميل بيانات المستخدمين، حاول لاحقاً'));
    }
  }
}