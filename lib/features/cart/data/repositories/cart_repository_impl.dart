import 'package:dartz/dartz.dart';
import '../../../../core/networks/failures.dart';
import '../../../../core/utils/storage/shared_pref.dart';
import '../../domain/entities/cart_item_entity.dart';
import '../../domain/repositories/cart_repoitory.dart';
import '../data_services/cart_service.dart';
import '../models/cart_item_local_model.dart';
import '../models/cart_product_model.dart';
import '../models/cart_request_model.dart';

class CartRepositoryImpl implements CartRepository {
  final CartService cartService;

  CartRepositoryImpl(this.cartService);

  @override
  Future<Either<Failures, List<CartItemEntity>>> addToCart(
    CartItemEntity item,
  ) async {
    try {
      final updatedLocalItems = await SharedPref.addOrIncrementItem(
        CartItemLocalModel(
          productId: item.productId,
          name: item.name,
          imageUrl: item.imageUrl,
          price: item.price,
          quantity: item.quantity,
        ),
      );

      _syncToServerInBackground(updatedLocalItems);

      return Right(_mapToEntities(updatedLocalItems));
    } catch (e) {
      return Left(Failures(e.toString()));
    }
  }

  @override
  Future<Either<Failures, List<CartItemEntity>>> getCartItems() async {
    try {
      final items = await SharedPref.getCartItems();
      return Right(_mapToEntities(items));
    } catch (e) {
      return Left(Failures(e.toString()));
    }
  }

  void _syncToServerInBackground(List<CartItemLocalModel> items) {
    const userId = 1;

    cartService
        .addToCart(
          CartRequestModel(
            userId: userId,
            date: DateTime.now().toIso8601String().split('T').first,
            products: items
                .map(
                  (e) => CartProductModel(
                    productId: e.productId,
                    quantity: e.quantity,
                  ),
                )
                .toList(),
          ),
        )
        .catchError((_) {});
  }

  List<CartItemEntity> _mapToEntities(List<CartItemLocalModel> items) {
    return items
        .map(
          (e) => CartItemEntity(
            productId: e.productId ?? 0,
            name: e.name ?? '',
            price: e.price ?? 0,
            imageUrl: e.imageUrl ?? '',
            quantity: e.quantity ?? 0,
          ),
        )
        .toList();
  }

  @override
  Future<Either<Failures, List<CartItemEntity>>> removeFromCart(
    int productId,
  ) async {
    try {
      final items = await SharedPref.removeItem(productId);
      return Right(_mapToEntities(items));
    } catch (e) {
      return Left(Failures(e.toString()));
    }
  }
}
