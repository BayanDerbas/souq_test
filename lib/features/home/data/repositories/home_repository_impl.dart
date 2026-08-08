import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/networks/failures.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../data_services/home_service.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeService homeService;

  HomeRepositoryImpl(this.homeService);

  @override
  Future<Either<Failures, List<ProductEntity>>> getProducts() async {
    try {
      final models = await homeService.getProducts();

      final entities = models
          .map((m) => ProductEntity(
                id: m.id,
                name: m.title ?? '',
                price: m.price ?? 0,
                imageUrl: m.image ?? '',
                rating: m.rating?.rate ?? 0,
                category: m.category,
              ))
          .toList();

      return Right(entities);
    } on DioException catch (e) {
      return Left(Failures.fromDioError(e));
    } catch (e) {
      return Left(Failures(e.toString()));
    }
  }

  @override
  Future<Either<Failures, List<String>>> getCategories() async {
    try {
      final categories = await homeService.getCategories();
      return Right(categories);
    } on DioException catch (e) {
      return Left(Failures.fromDioError(e));
    } catch (e) {
      return Left(Failures(e.toString()));
    }
  }
}