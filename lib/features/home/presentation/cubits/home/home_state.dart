part of 'home_cubit.dart';

enum HomeStatus { initial, loading, loaded, failure }

class HomeState extends Equatable {
  final HomeStatus status;
  final List<CategoryModel> categories;
  final List<ProductModel> products;
  final String selectedCategoryId;
  final String searchQuery;
  final int cartCount;

  const HomeState({
    required this.status,
    required this.categories,
    required this.products,
    required this.selectedCategoryId,
    required this.searchQuery,
    required this.cartCount,
  });

  factory HomeState.initial() => const HomeState(
        status: HomeStatus.initial,
        categories: [],
        products: [],
        selectedCategoryId: 'all',
        searchQuery: '',
        cartCount: 0,
      );

  List<ProductModel> get filteredProducts {
    return products.where((p) {
      final matchesQuery =
          searchQuery.isEmpty || p.name.contains(searchQuery);
      return matchesQuery;
    }).toList();
  }

  HomeState copyWith({
    HomeStatus? status,
    List<CategoryModel>? categories,
    List<ProductModel>? products,
    String? selectedCategoryId,
    String? searchQuery,
    int? cartCount,
  }) {
    return HomeState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      products: products ?? this.products,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      searchQuery: searchQuery ?? this.searchQuery,
      cartCount: cartCount ?? this.cartCount,
    );
  }

  @override
  List<Object?> get props => [
        status,
        categories,
        products,
        selectedCategoryId,
        searchQuery,
        cartCount,
      ];
}
