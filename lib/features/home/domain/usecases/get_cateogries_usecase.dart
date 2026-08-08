import 'package:dartz/dartz.dart';
import '../../../../core/networks/failures.dart';
import '../repositories/home_repository.dart';

class GetCategoriesUseCase {
  final HomeRepository repository;

  GetCategoriesUseCase(this.repository);

  Future<Either<Failures, List<String>>> call() {
    return repository.getCategories();
  }
}