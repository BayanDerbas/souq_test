import 'package:dartz/dartz.dart';
import '../../../../core/networks/failures.dart';
import '../entities/cart_item_entity.dart';

abstract class CartRepository {
  Future<Either<Failures, List<CartItemEntity>>> getCartItems();
  Future<Either<Failures, List<CartItemEntity>>> addToCart(
      CartItemEntity item);
  Future<Either<Failures, List<CartItemEntity>>> removeFromCart(
      int productId);
}