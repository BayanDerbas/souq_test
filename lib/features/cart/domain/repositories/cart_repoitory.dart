import 'package:dartz/dartz.dart';
import '../../../../core/networks/failures.dart';
import '../entities/cart_item_entity.dart';
import '../entities/saved_cart_entity.dart';

abstract class CartRepository {
  Future<Either<Failures, List<CartItemEntity>>> getCartItems();
  Future<Either<Failures, List<CartItemEntity>>> addToCart(
      CartItemEntity item);
  Future<Either<Failures, List<CartItemEntity>>> removeFromCart(
      int productId);
  Future<Either<Failures, List<CartItemEntity>>> updateQuantity(
      int productId, int quantity);
  Future<Either<Failures, List<CartItemEntity>>> moveCurrentCartToSaved();
  Future<Either<Failures, List<SavedCartEntity>>> getSavedCartItems();
}