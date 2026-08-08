import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/signup_request_model.dart';
import '../models/signup_response_model.dart';

part 'signup_service.g.dart';

@RestApi()
abstract class SignupService {
  factory SignupService(Dio dio, {String baseUrl}) = _SignupService;

  @POST('/users')
  Future<SignupResponseModel> signup(@Body() SignupRequestModel body);
}