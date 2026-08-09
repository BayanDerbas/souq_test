import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import '../../../../core/networks/api_constants.dart';
import '../models/product_model.dart';

part 'product_service.g.dart';

@RestApi()
abstract class ProductService {
  factory ProductService(Dio dio, {String baseUrl}) = _ProductService;

  @GET(ApiConstants.productDetails)
  Future<ProductModel> getProductDetails(@Path('id') int id);
}