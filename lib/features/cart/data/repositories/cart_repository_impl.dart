import 'dart:developer';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/networks/failures.dart';
import '../../../../core/utils/storage/shared_pref.dart';
import '../../../auth/profile/domain/usecases/get_all_users_usecase.dart';
import '../../../home/domain/usecases/get_product_usecase.dart';
import '../../domain/entities/cart_item_entity.dart';
import '../../domain/entities/saved_cart_entity.dart';
import '../../domain/repositories/cart_repoitory.dart';
import '../data_services/cart_service.dart';
import '../models/cart_item_local_model.dart';
import '../models/cart_product_model.dart';
import '../models/cart_request_model.dart';
import '../models/saved_cart_local_model.dart';

class CartRepositoryImpl implements CartRepository {
  final CartService cartService;
  final GetAllUsersUseCase getAllUsersUseCase;
  final GetProductsUseCase getProductsUseCase;
  static const int _fallbackUserId = 1;

  CartRepositoryImpl(
    this.cartService,
    this.getAllUsersUseCase,
    this.getProductsUseCase,
  );

  @override
  Future<Either<Failures, List<CartItemEntity>>> addToCart(
    CartItemEntity item,
  ) async {
    try {
      final currentItems = await SharedPref.getCartItems();
      final updatedLocalItems = [...currentItems];
      final existingIndex = updatedLocalItems.indexWhere(
        (e) => e.productId == item.productId,
      );

      if (existingIndex != -1) {
        final existing = updatedLocalItems[existingIndex];
        final currentQuantity = existing.quantity ?? 0;
        final delta = item.quantity;
        updatedLocalItems[existingIndex] = existing.copyWith(
          quantity: currentQuantity + delta,
        );
      } else {
        updatedLocalItems.add(
          CartItemLocalModel(
            productId: item.productId,
            name: item.name,
            imageUrl: item.imageUrl,
            price: item.price,
            quantity: item.quantity,
          ),
        );
      }

      await SharedPref.setCartItems(updatedLocalItems);

      final syncFailure = await _syncToServerAndReportFailure(
        updatedLocalItems,
      );
      if (syncFailure != null) {
        await SharedPref.setCartItems(currentItems);
        return Left(syncFailure);
      }

      return Right(_mapToEntities(updatedLocalItems));
    } catch (e, st) {
      log(
        'CartRepositoryImpl.addToCart failed',
        error: e,
        stackTrace: st,
        name: 'CartRepository',
      );
      return Left(Failures('تعذر إضافة المنتج إلى السلة'));
    }
  }

  @override
  Future<Either<Failures, List<CartItemEntity>>> getCartItems() async {
    try {
      final items = await SharedPref.getCartItems();
      return Right(_mapToEntities(items));
    } catch (e, st) {
      log(
        'CartRepositoryImpl.getCartItems failed',
        error: e,
        stackTrace: st,
        name: 'CartRepository',
      );
      return Left(Failures('تعذر تحميل السلة، حاول لاحقاً'));
    }
  }

  @override
  Future<Either<Failures, List<CartItemEntity>>> removeFromCart(
    int productId,
  ) async {
    try {
      final items = await SharedPref.removeItem(productId);
      return Right(_mapToEntities(items));
    } catch (e, st) {
      log(
        'CartRepositoryImpl.removeFromCart failed',
        error: e,
        stackTrace: st,
        name: 'CartRepository',
      );
      return Left(Failures('تعذر حذف المنتج من السلة'));
    }
  }

  @override
  Future<Either<Failures, List<CartItemEntity>>> updateQuantity(
    int productId,
    int quantity,
  ) async {
    try {
      final items = await SharedPref.getCartItems();
      final updated = items.map((e) {
        return e.productId == productId ? e.copyWith(quantity: quantity) : e;
      }).toList();
      await SharedPref.setCartItems(updated);
      return Right(_mapToEntities(updated));
    } catch (e, st) {
      log(
        'CartRepositoryImpl.updateQuantity failed',
        error: e,
        stackTrace: st,
        name: 'CartRepository',
      );
      return Left(Failures('تعذر تحديث الكمية'));
    }
  }

  @override
  Future<Either<Failures, List<CartItemEntity>>>
  moveCurrentCartToSaved() async {
    try {
      await SharedPref.moveCartToSaved();
      return const Right([]);
    } catch (e, st) {
      log(
        'CartRepositoryImpl.moveCurrentCartToSaved failed',
        error: e,
        stackTrace: st,
        name: 'CartRepository',
      );
      return Left(Failures('تعذر حفظ السلة'));
    }
  }

  @override
  Future<Either<Failures, List<SavedCartEntity>>> getSavedCartItems() async {
    try {
      final localSaved = await SharedPref.getSavedCarts();
      final localEntities = localSaved.map(_toSavedEntity).toList();

      final apiEntities = await _getApiCartsAsSaved();

      return Right([...localEntities, ...apiEntities]);
    } catch (e, st) {
      log(
        'CartRepositoryImpl.getSavedCartItems failed',
        error: e,
        stackTrace: st,
        name: 'CartRepository',
      );
      return Left(Failures('تعذر تحميل العناصر المحفوظة'));
    }
  }

  Future<List<SavedCartEntity>> _getApiCartsAsSaved() async {
    try {
      final currentUserId = await _resolveCurrentUserId();

      if (currentUserId == null) return [];

      final rawCarts = await cartService.getAllCarts();

      final ownCarts = rawCarts.where(
        (cart) => cart.userId?.toInt() == currentUserId,
      );

      final usersResult = await getAllUsersUseCase();
      final users = usersResult.fold((_) => [], (u) => u);

      final productsResult = await getProductsUseCase();
      final products = productsResult.fold((_) => [], (p) => p);

      return ownCarts.map((cart) {
        final items = (cart.products ?? const []).map((p) {
          final productId = p.productId?.toInt() ?? 0;
          final product = _findProduct(products, productId);
          final qty = (p.quantity ?? 1).toInt();
          return CartItemEntity(
            productId: productId,
            name: product?.name ?? 'منتج',
            imageUrl: product?.imageUrl ?? '',
            price: product?.price ?? 0,
            quantity: qty,
          );
        }).toList();

        final ownerUsername = _findUsername(users, cart.userId?.toInt());

        return SavedCartEntity(
          id: cart.id?.toString() ?? '',
          ownerLabel: ownerUsername,
          date: cart.date,
          items: items,
        );
      }).toList();
    } catch (e, st) {
      log(
        'CartRepositoryImpl._getApiCartsAsSaved failed',
        error: e,
        stackTrace: st,
        name: 'CartRepository',
      );
      return [];
    }
  }

  Future<int?> _resolveCurrentUserId() async {
    final session = await SharedPref.getLoginSession();
    if (session == null) return null;

    if (session.isLocalAccount) {
      final localProfile = await SharedPref.getUserProfile();
      final parsedId = localProfile != null
          ? int.tryParse(localProfile.id)
          : null;
      if (parsedId != null) return parsedId;

      final usersResult = await getAllUsersUseCase();
      final users = usersResult.fold((_) => [], (u) => u);
      return _findUserId(users, session.username) ?? _fallbackUserId;
    }

    final usersResult = await getAllUsersUseCase();
    final users = usersResult.fold((_) => [], (u) => u);

    return _findUserId(users, session.username) ?? _fallbackUserId;
  }

  Future<Failures?> _syncToServerAndReportFailure(
    List<CartItemLocalModel> items,
  ) async {
    try {
      final userId = await _resolveCurrentUserId();
      await _syncToServerInBackground(items, userId);
      return null;
    } catch (e) {
      if (_isNetworkRelatedError(e)) {
        return Failures('تأكد من الاتصال بالإنترنت');
      }
      rethrow;
    }
  }

  Future<void> _syncToServerInBackground(
    List<CartItemLocalModel> items,
    int? userId,
  ) async {
    try {
      await cartService.addToCart(
        CartRequestModel(
          userId: userId ?? _fallbackUserId,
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
      );
    } catch (e, st) {
      log(
        'CartRepositoryImpl._syncToServerInBackground (network) failed',
        error: e,
        stackTrace: st,
        name: 'CartRepository',
      );
      if (_isNetworkRelatedError(e)) {
        rethrow;
      }
    }
  }

  bool _isNetworkRelatedError(Object error) {
    if (error is DioException) {
      return error.type == DioExceptionType.connectionError ||
          error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.sendTimeout ||
          error.type == DioExceptionType.receiveTimeout;
    }

    return error is SocketException;
  }

  int? _findUserId(List users, String username) {
    for (final u in users) {
      if (u.username == username) return u.id as int?;
    }
    return null;
  }

  String? _findUsername(List users, int? userId) {
    if (userId == null) return null;
    for (final u in users) {
      if (u.id == userId) return u.username as String?;
    }
    return null;
  }

  dynamic _findProduct(List products, int productId) {
    for (final p in products) {
      if (p.id == productId) return p;
    }
    return null;
  }

  SavedCartEntity _toSavedEntity(SavedCartLocalModel m) => SavedCartEntity(
    id: m.id,
    ownerLabel: null,
    date: m.date,
    items: _mapToEntities(m.items),
  );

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
}
