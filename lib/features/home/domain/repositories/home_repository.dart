import 'package:dartz/dartz.dart';
import '../../../../core/networks/failures.dart';
import '../entities/product_entity.dart';

abstract class HomeRepository {
  Future<Either<Failures, List<ProductEntity>>> getProducts();

  Future<Either<Failures, List<String>>> getCategories();
}