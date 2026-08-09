import 'package:dartz/dartz.dart';

import '../../../../../core/networks/failures.dart';
import '../../entities/cart_item_entity.dart';
import '../../repositories/cart_repoitory.dart';

class GetCartItemsUseCase {
  final CartRepository repository;

  GetCartItemsUseCase(this.repository);

  Future<Either<Failures, List<CartItemEntity>>> call() {
    return repository.getCartItems();
  }
}