import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../../../core/networks/api_constants.dart';
import '../models/signup_request_model.dart';
import '../models/signup_response_model.dart';

part 'signup_service.g.dart';

@RestApi()
abstract class SignupService {
  factory SignupService(Dio dio, {String baseUrl}) = _SignupService;

  @POST(ApiConstants.signup)
  Future<SignupResponseModel> signup(@Body() SignupRequestModel body);
}