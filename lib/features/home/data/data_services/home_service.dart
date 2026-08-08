import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/networks/api_constants.dart';
import '../models/product_model.dart';

part 'home_service.g.dart';

@RestApi()
abstract class HomeService {
  factory HomeService(Dio dio, {String baseUrl}) = _HomeService;

  @GET(ApiConstants.products)
  Future<List<ProductModel>> getProducts();

  @GET(ApiConstants.categories)
  Future<List<String>> getCategories();
}