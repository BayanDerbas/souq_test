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
  final bool isFavorite;
  final bool isAddingToCart;

  const ProductDetailsState({
    this.status = ProductDetailsStatus.initial,
    this.product,
    this.errorMessage,
    this.availableColors = const [],
    this.availableSizes = const [],
    this.selectedColor,
    this.selectedSize,
    this.isFavorite = false,
    this.isAddingToCart = false,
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
    bool? isFavorite,
    bool? isAddingToCart,
  }) {
    return ProductDetailsState(
      status: status ?? this.status,
      product: product ?? this.product,
      errorMessage: errorMessage,
      availableColors: availableColors ?? this.availableColors,
      availableSizes: availableSizes ?? this.availableSizes,
      selectedColor: selectedColor ?? this.selectedColor,
      selectedSize: selectedSize ?? this.selectedSize,
      isFavorite: isFavorite ?? this.isFavorite,
      isAddingToCart: isAddingToCart ?? this.isAddingToCart,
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
        isFavorite,
        isAddingToCart,
      ];
}