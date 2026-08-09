import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/cart_item_entity.dart';
import '../../domain/usecases/get_carts/get_carts_usecase.dart';
import '../../domain/usecases/remove_from_cart/remove_from_cart_usecase.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final GetCartItemsUseCase getCartItemsUseCase;
  final RemoveFromCartUseCase removeFromCartUseCase;

  CartCubit(this.getCartItemsUseCase, this.removeFromCartUseCase)
      : super(CartState.initial());

  Future<void> loadCart() async {
    emit(state.copyWith(status: CartStatus.loading));

    final result = await getCartItemsUseCase();

    result.fold(
      (failure) => emit(state.copyWith(
        status: CartStatus.failure,
        errorMessage: failure.message,
      )),
      (items) => emit(state.copyWith(
        status: CartStatus.loaded,
        items: items,
      )),
    );
  }

  Future<void> removeItem(int productId) async {
    final result = await removeFromCartUseCase(productId);

    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (items) => emit(state.copyWith(items: items)),
    );
  }
}