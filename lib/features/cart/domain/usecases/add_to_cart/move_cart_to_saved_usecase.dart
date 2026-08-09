import 'package:dartz/dartz.dart';
import '../../../../../core/networks/failures.dart';
import '../../entities/cart_item_entity.dart';
import '../../repositories/cart_repoitory.dart';

class MoveCartToSavedUseCase {
  final CartRepository repository;
  MoveCartToSavedUseCase(this.repository);
  Future<Either<Failures, List<CartItemEntity>>> call() =>
      repository.moveCurrentCartToSaved();
}