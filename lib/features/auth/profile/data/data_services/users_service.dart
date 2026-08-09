import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../../core/networks/api_constants.dart';
import '../models/user_model.dart';

part 'users_service.g.dart';

@RestApi()
abstract class UsersService {
  factory UsersService(Dio dio, {String baseUrl}) = _UsersService;

  @GET(ApiConstants.users)
  Future<List<UserModel>> getAllUsers();
}