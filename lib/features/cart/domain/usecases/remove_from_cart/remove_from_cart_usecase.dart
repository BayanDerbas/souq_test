import 'package:dartz/dartz.dart';

import '../../../../../core/networks/failures.dart';
import '../../entities/cart_item_entity.dart';
import '../../repositories/cart_repoitory.dart';

class RemoveFromCartUseCase {
  final CartRepository repository;

  RemoveFromCartUseCase(this.repository);

  Future<Either<Failures, List<CartItemEntity>>> call(int productId) {
    return repository.removeFromCart(productId);
  }
}