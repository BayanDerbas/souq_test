import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../../../core/networks/failures.dart';
import '../../../domain/signup/entities/signup_entity.dart';
import '../../../domain/signup/repositories/signup_repository.dart';
import '../data_services/signup_service.dart';
import '../models/signup_request_model.dart';

class SignupRepositoryImpl implements SignupRepository {
  final SignupService signupService;

  SignupRepositoryImpl(this.signupService);

  @override
  Future<Either<Failures, SignupEntity>> signup({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      final response = await signupService.signup(
        SignupRequestModel(
          username: username,
          email: email,
          password: password,
        ),
      );
      return Right(SignupEntity(
        id: response.id,
        username: response.username,
        email: response.email,
      ));
    } on DioException catch (e) {
      return Left(Failures.fromDioError(e));
    } catch (e) {
      return Left(Failures(e.toString()));
    }
  }
}