part of 'product_details_cubit.dart';

enum ProductDetailsStatus { initial, loading, success, failure }

class ProductDetailsState extends Equatable {
  final ProductDetailsStatus status;
  final ProductEntity? product;
  final String? errorMessage;
  final List<String> availableColors;
  final List<int> availableSizes;
  final String? selectedColor;
  final int? selectedSize;
  final int quantity;
  final bool isAddingToCart;
  final int cartEventId;

  const ProductDetailsState({
    this.status = ProductDetailsStatus.initial,
    this.product,
    this.errorMessage,
    this.availableColors = const [],
    this.availableSizes = const [],
    this.selectedColor,
    this.selectedSize,
    this.quantity = 1,
    this.isAddingToCart = false,
    this.cartEventId = 0,
  });

  factory ProductDetailsState.initial() => const ProductDetailsState();

  ProductDetailsState copyWith({
    ProductDetailsStatus? status,
    ProductEntity? product,
    String? errorMessage,
    List<String>? availableColors,
    List<int>? availableSizes,
    String? selectedColor,
    int? selectedSize,
    int? quantity,
    bool? isAddingToCart,
    int? cartEventId,
  }) {
    return ProductDetailsState(
      status: status ?? this.status,
      product: product ?? this.product,
      errorMessage: errorMessage,
      availableColors: availableColors ?? this.availableColors,
      availableSizes: availableSizes ?? this.availableSizes,
      selectedColor: selectedColor ?? this.selectedColor,
      selectedSize: selectedSize ?? this.selectedSize,
      quantity: quantity ?? this.quantity,
      isAddingToCart: isAddingToCart ?? this.isAddingToCart,
      cartEventId: cartEventId ?? this.cartEventId,
    );
  }

  @override
  List<Object?> get props => [
        status,
        product,
        errorMessage,
        availableColors,
        availableSizes,
        selectedColor,
        selectedSize,
        quantity,
        isAddingToCart,
        cartEventId,
      ];
}