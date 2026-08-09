import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/networks/failures.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/product_repository.dart';
import '../data_sources/product_service.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductService productService;

  ProductRepositoryImpl(this.productService);

  @override
  Future<Either<Failures, ProductEntity>> getProductDetails(int id) async {
    try {
      final response = await productService.getProductDetails(id);
      final price = response.price ?? 0;

      return Right(
        ProductEntity(
          id: response.id ?? id,
          name: response.title ?? '',
          category: response.category ?? '',
          price: price,
          oldPrice: price > 0 ? price : null,
          description: response.description ?? '',
          imageUrl: response.image ?? '',
          rating: response.rating?.rate ?? 0,
          ratingCount: response.rating?.count ?? 0,
          stockCount: 15,
        ),
      );
    } on DioException catch (e) {
      return Left(Failures.fromDioError(e));
    } catch (e) {
      return Left(Failures(e.toString()));
    }
  }
}