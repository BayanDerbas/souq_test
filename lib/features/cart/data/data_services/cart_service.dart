import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import '../../../../core/networks/api_constants.dart';
import '../models/cart_api_model.dart';
import '../models/cart_request_model.dart';
import '../models/cart_response_model.dart';

part 'cart_service.g.dart';

@RestApi()
abstract class CartService {
  factory CartService(Dio dio, {String baseUrl}) = _CartService;

  @POST(ApiConstants.carts)
  Future<CartResponseModel> addToCart(@Body() CartRequestModel request);

  @GET(ApiConstants.carts)
  Future<List<CartApiModel>> getAllCarts();
}