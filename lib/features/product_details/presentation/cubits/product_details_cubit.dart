import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/usecase/get_product_details_usecase.dart';

part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final GetProductDetailsUseCase getProductDetailsUseCase;

  ProductDetailsCubit(this.getProductDetailsUseCase)
      : super(ProductDetailsState.initial());

  static const _mockColors = ['أسود', 'بني', 'خلي'];
  static const _mockSizes = [44, 43, 42, 41, 40];

  Future<void> loadProduct(int id) async {
    emit(state.copyWith(status: ProductDetailsStatus.loading));

    final result = await getProductDetailsUseCase(id);

    result.fold(
      (failure) => emit(state.copyWith(
        status: ProductDetailsStatus.failure,
        errorMessage: failure.message,
      )),
      (product) => emit(state.copyWith(
        status: ProductDetailsStatus.success,
        product: product,
        availableColors: _mockColors,
        availableSizes: _mockSizes,
        selectedColor: _mockColors.first,
        selectedSize: _mockSizes.last,
      )),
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

  void toggleFavorite() {
    emit(state.copyWith(isFavorite: !state.isFavorite));
  }

  Future<void> addToCart() async {
    if (state.product == null || state.isAddingToCart) return;
    emit(state.copyWith(isAddingToCart: true));
    await Future.delayed(const Duration(milliseconds: 500));
    if (isClosed) return;
    emit(state.copyWith(isAddingToCart: false));
  }
}