import 'package:dartz/dartz.dart';
import '../../../../../core/networks/failures.dart';
import '../../entities/cart_item_entity.dart';
import '../../repositories/cart_repoitory.dart';

class UpdateCartQuantityUseCase {
  final CartRepository repository;
  UpdateCartQuantityUseCase(this.repository);
  Future<Either<Failures, List<CartItemEntity>>> call(
          int productId, int quantity) =>
      repository.updateQuantity(productId, quantity);
}