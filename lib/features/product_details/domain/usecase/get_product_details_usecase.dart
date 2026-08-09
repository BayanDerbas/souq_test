import 'package:dartz/dartz.dart';
import '../../../../core/networks/failures.dart';
import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class GetProductDetailsUseCase {
  final ProductRepository repository;

  GetProductDetailsUseCase(this.repository);

  Future<Either<Failures, ProductEntity>> call(int id) {
    return repository.getProductDetails(id);
  }
}