import 'package:dartz/dartz.dart';
import '../../../../../core/networks/failures.dart';
import '../../entities/saved_cart_entity.dart';
import '../../repositories/cart_repoitory.dart';

class GetSavedCartUseCase {
  final CartRepository repository;
  GetSavedCartUseCase(this.repository);

  Future<Either<Failures, List<SavedCartEntity>>> call() =>
      repository.getSavedCartItems();
}