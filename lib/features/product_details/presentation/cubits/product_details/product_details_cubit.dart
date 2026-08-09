import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../cart/domain/entities/cart_item_entity.dart';
import '../../../../cart/domain/usecases/add_to_cart/add_to_cart_usecase.dart';
import '../../../domain/entities/product_entity.dart';
import '../../../domain/usecase/get_product_details_usecase.dart';

part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final GetProductDetailsUseCase getProductDetailsUseCase;
  final AddToCartUseCase addToCartUseCase;

  ProductDetailsCubit(this.getProductDetailsUseCase, this.addToCartUseCase)
    : super(ProductDetailsState.initial());

  Future<void> loadProduct(int id) async {
    emit(state.copyWith(status: ProductDetailsStatus.loading));

    final result = await getProductDetailsUseCase(id);

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: ProductDetailsStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (product) => emit(
        state.copyWith(status: ProductDetailsStatus.success, product: product),
      ),
    );
  }

  void selectColor(String color) {
    if (color == state.selectedColor) return;
    emit(state.copyWith(selectedColor: color));
  }

  void selectSize(int size) {
    if (size == state.selectedSize) return;
    emit(state.copyWith(selectedSize: size));
  }

  void increaseQuantity() {
    emit(state.copyWith(quantity: state.quantity + 1));
  }

  void decreaseQuantity() {
    if (state.quantity <= 1) return;
    emit(state.copyWith(quantity: state.quantity - 1));
  }

  Future<void> addToCart() async {
    if (state.product == null || state.isAddingToCart) return;
    emit(state.copyWith(isAddingToCart: true));

    final product = state.product!;
    final result = await addToCartUseCase(
      CartItemEntity(
        productId: product.id,
        name: product.name,
        price: product.price,
        imageUrl: product.imageUrl,
        quantity: state.quantity,
      ),
    );

    if (isClosed) return;

    result.fold(
      (failure) => emit(
        state.copyWith(
          isAddingToCart: false,
          errorMessage: failure.message,
          cartEventId: state.cartEventId + 1,
        ),
      ),
      (_) => emit(
        state.copyWith(
          isAddingToCart: false,
          quantity: 1,
          cartEventId: state.cartEventId + 1,
          errorMessage: null,
        ),
      ),
    );
  }
}
