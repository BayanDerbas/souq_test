import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';
import '../../../../../../core/networks/failures.dart';
import '../../../../../../core/utils/storage/secure_storage.dart';
import '../../../../../../core/utils/storage/shared_pref.dart';
import '../../../../profile/domain/repositories/users_repository.dart';
import '../../../domain/login/entities/login_entity.dart';
import '../../../domain/login/repositories/login_repository.dart';
import '../data_services/login_service.dart';
import '../models/login_local_session_model.dart';
import '../models/login_request_model.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginService loginService;
  final UsersRepository usersRepository;

  LoginRepositoryImpl(this.loginService, this.usersRepository);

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
      await SharedPref.saveLoginSession(
        LoginSessionLocalModel(username: username, isLocalAccount: false),
      );
      usersRepository.getAllUsers();

      return Right(LoginEntity(token: response.token));
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        final localResult = await _tryLocalLogin(username, password);
        if (localResult != null) return Right(localResult);
      }
      return Left(Failures.fromDioError(e));
    } catch (e) {
      return Left(Failures(e.toString()));
    }
  }

  Future<LoginEntity?> _tryLocalLogin(
    String username,
    String password,
  ) async {
    final profile = await SharedPref.getUserProfile();
    if (profile == null) return null;

    final matches =
        profile.username == username && profile.password == password;
    if (!matches) return null;

    final localToken = const Uuid().v4();
    await SecureStorage.saveToken(localToken);
    await SharedPref.saveLoginSession(
      LoginSessionLocalModel(username: username, isLocalAccount: true),
    );
    return LoginEntity(token: localToken);
  }
}