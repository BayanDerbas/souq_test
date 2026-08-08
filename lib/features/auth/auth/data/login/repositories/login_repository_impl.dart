import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../../../core/networks/failures.dart';
import '../../../../../../core/utils/storage/secure_storage.dart';
import '../../../domain/login/entities/login_entity.dart';
import '../../../domain/login/repositories/login_repository.dart';
import '../data_services/login_service.dart';
import '../models/login_request_model.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginService loginService;

  LoginRepositoryImpl(this.loginService);

  @override
  Future<Either<Failures, LoginEntity>> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await loginService.login(
        LoginRequestModel(username: username, password: password),
      );
      await SecureStorage.saveToken(response.token!);
      return Right(LoginEntity(token: response.token));
    } on DioException catch (e) {
      return Left(Failures.fromDioError(e));
    } catch (e) {
      return Left(Failures(e.toString()));
    }
  }
}