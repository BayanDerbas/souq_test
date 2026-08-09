import 'package:dartz/dartz.dart';
import '../../../../core/networks/failures.dart';
import '../entities/product_entity.dart';

abstract class ProductRepository {
  Future<Either<Failures, ProductEntity>> getProductDetails(int id);
}