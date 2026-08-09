import 'package:dartz/dartz.dart';

import '../../../../../core/networks/failures.dart';
import '../../entities/cart_item_entity.dart';
import '../../repositories/cart_repoitory.dart';

class AddToCartUseCase {
  final CartRepository repository;

  AddToCartUseCase(this.repository);

  Future<Either<Failures, List<CartItemEntity>>> call(CartItemEntity item) {
    return repository.addToCart(item);
  }
}