import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../cart/domain/entities/cart_item_entity.dart';
import '../../../../cart/domain/usecases/add_to_cart/add_to_cart_usecase.dart';
import '../../../domain/entities/product_entity.dart';
import '../../../domain/usecases/get_cateogries_usecase.dart';
import '../../../domain/usecases/get_product_usecase.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetProductsUseCase getProductsUseCase;
  final GetCategoriesUseCase getCategoriesUseCase;
  final AddToCartUseCase addToCartUseCase;

  HomeCubit(
    this.getProductsUseCase,
    this.getCategoriesUseCase,
    this.addToCartUseCase,
  ) : super(HomeState.initial());

  Future<void> loadHomeData() async {
    emit(state.copyWith(status: HomeStatus.loading));

    final productsFuture = getProductsUseCase();
    final categoriesFuture = getCategoriesUseCase();

    final productsResult = await productsFuture;
    final categoriesResult = await categoriesFuture;

    if (productsResult.isLeft() || categoriesResult.isLeft()) {
      final errorMessage =
          productsResult.fold((f) => f.message, (_) => null) ??
          categoriesResult.fold((f) => f.message, (_) => null);

      emit(
        state.copyWith(status: HomeStatus.failure, errorMessage: errorMessage),
      );
      return;
    }

    final products = productsResult.getOrElse(() => <ProductEntity>[]);
    final apiCategories = categoriesResult.getOrElse(() => <String>[]);

    emit(
      state.copyWith(
        status: HomeStatus.loaded,
        categories: [kAllCategoryId, ...apiCategories],
        products: products,
      ),
    );
  }

  void selectCategory(String categoryId) {
    emit(state.copyWith(selectedCategoryId: categoryId));
  }

  void searchChanged(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  Future<void> addToCart(ProductEntity product) async {
    final result = await addToCartUseCase(
      CartItemEntity(
        productId: product.id ?? 0,
        name: product.name,
        price: product.price,
        imageUrl: product.imageUrl,
        quantity: 1,
      ),
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          errorMessage: failure.message,
          cartEventId: state.cartEventId + 1,
        ),
      ),
      (items) => emit(
        state.copyWith(
          cartCount: items.fold<int>(0, (sum, e) => sum + e.quantity),
          cartEventId: state.cartEventId + 1,
          errorMessage: null,
        ),
      ),
    );
  }
}
