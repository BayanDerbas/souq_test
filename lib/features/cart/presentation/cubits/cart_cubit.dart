import 'dart:developer';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/cart_item_entity.dart';
import '../../domain/entities/saved_cart_entity.dart';
import '../../domain/usecases/add_to_cart/get_saved_cart_usecase.dart';
import '../../domain/usecases/add_to_cart/move_cart_to_saved_usecase.dart';
import '../../domain/usecases/add_to_cart/update_cart_quantity_usecase.dart';
import '../../domain/usecases/get_carts/get_carts_usecase.dart';
import '../../domain/usecases/remove_from_cart/remove_from_cart_usecase.dart';
import '../widgets/custom_cart_tab_switcher.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final GetCartItemsUseCase getCartItemsUseCase;
  final RemoveFromCartUseCase removeFromCartUseCase;
  final GetSavedCartUseCase getSavedCartUseCase;
  final MoveCartToSavedUseCase moveCartToSavedUseCase;
  final UpdateCartQuantityUseCase updateCartQuantityUseCase;

  CartCubit(
    this.getCartItemsUseCase,
    this.removeFromCartUseCase,
    this.getSavedCartUseCase,
    this.moveCartToSavedUseCase,
    this.updateCartQuantityUseCase,
  ) : super(CartState.initial());

  Future<void> loadCart() async {
    emit(state.copyWith(status: CartStatus.loading));

    final currentResult = await getCartItemsUseCase();
    final savedResult = await getSavedCartUseCase();

    final currentItems = currentResult.fold((failure) {
      log('CartCubit.loadCart current failed: ${failure.message}',
          name: 'CartCubit');
      return <CartItemEntity>[];
    }, (items) => items);

    final savedGroups = savedResult.fold((failure) {
      log('CartCubit.loadCart saved failed: ${failure.message}',
          name: 'CartCubit');
      return <SavedCartEntity>[];
    }, (groups) => groups);

    emit(state.copyWith(
      status: CartStatus.loaded,
      items: currentItems,
      savedGroups: savedGroups,
      errorMessage: null,
    ));
  }

  Future<void> removeItem(int productId) async {
    final result = await removeFromCartUseCase(productId);
    result.fold(
      (failure) {
        log('CartCubit.removeItem failed: ${failure.message}',
            name: 'CartCubit');
        emit(state.copyWith(errorMessage: 'تعذر حذف المنتج'));
      },
      (items) => emit(state.copyWith(items: items, errorMessage: null)),
    );
  }

  Future<void> incrementQuantity(int productId) async {
    final item = state.items.firstWhere((e) => e.productId == productId);
    final result =
        await updateCartQuantityUseCase(productId, item.quantity + 1);
    result.fold(
      (failure) => log('CartCubit.increment failed: ${failure.message}',
          name: 'CartCubit'),
      (items) => emit(state.copyWith(items: items)),
    );
  }

  Future<void> decrementQuantity(int productId) async {
    final item = state.items.firstWhere((e) => e.productId == productId);
    if (item.quantity <= 1) return;
    final result =
        await updateCartQuantityUseCase(productId, item.quantity - 1);
    result.fold(
      (failure) => log('CartCubit.decrement failed: ${failure.message}',
          name: 'CartCubit'),
      (items) => emit(state.copyWith(items: items)),
    );
  }

  Future<void> moveCurrentCartToSaved() async {
    if (state.items.isEmpty) return;
    final result = await moveCartToSavedUseCase();
    result.fold(
      (failure) {
        log('CartCubit.moveCurrentCartToSaved failed: ${failure.message}',
            name: 'CartCubit');
        emit(state.copyWith(errorMessage: 'تعذر حفظ السلة'));
      },
      (_) => loadCart(),
    );
  }

  void switchTab(CartTab tab) {
    emit(state.copyWith(selectedTab: tab));
  }
}