import 'package:dartz/dartz.dart';
import '../../../../core/networks/failures.dart';
import '../entities/product_entity.dart';
import '../repositories/home_repository.dart';

class GetProductsUseCase {
  final HomeRepository repository;

  GetProductsUseCase(this.repository);

  Future<Either<Failures, List<ProductEntity>>> call() {
    return repository.getProducts();
  }
}