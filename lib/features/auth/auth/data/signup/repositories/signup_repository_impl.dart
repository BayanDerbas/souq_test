import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';
import '../../../../../../core/networks/failures.dart';
import '../../../../../../core/utils/storage/shared_pref.dart';
import '../../../domain/signup/entities/signup_entity.dart';
import '../../../domain/signup/repositories/signup_repository.dart';
import '../data_services/signup_service.dart';
import '../models/signup_request_model.dart';
import '../models/user_profile_local_model.dart';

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

      await SharedPref.saveUserProfile(
        UserProfileLocalModel(
          id: response.id?.toString() ?? const Uuid().v4(),
          username: response.username ?? username,
          email: response.email ?? email,
          password: password,
          joinedAt: DateTime.now().toIso8601String(),
        ),
      );

      log("New Account saved locally : username: $username - ID: ${response.id}");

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