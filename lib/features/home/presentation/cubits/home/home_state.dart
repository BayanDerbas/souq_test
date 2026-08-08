part of 'home_cubit.dart';

enum HomeStatus { initial, loading, loaded, failure }

const String kAllCategoryId = 'all';

class HomeState extends Equatable {
  final HomeStatus status;

  final List<String> categories;

  final List<ProductEntity> products;
  final String selectedCategoryId;
  final String searchQuery;
  final int cartCount;
  final String? errorMessage;

  const HomeState({
    required this.status,
    required this.categories,
    required this.products,
    required this.selectedCategoryId,
    required this.searchQuery,
    required this.cartCount,
    this.errorMessage,
  });

  factory HomeState.initial() => const HomeState(
        status: HomeStatus.initial,
        categories: [kAllCategoryId],
        products: [],
        selectedCategoryId: kAllCategoryId,
        searchQuery: '',
        cartCount: 0,
      );

  List<ProductEntity> get filteredProducts {
    final query = searchQuery.trim().toLowerCase();
    return products.where((p) {
      final matchesQuery =
          query.isEmpty || p.name.toLowerCase().contains(query);
      final matchesCategory = selectedCategoryId == kAllCategoryId ||
          p.category == selectedCategoryId;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  HomeState copyWith({
    HomeStatus? status,
    List<String>? categories,
    List<ProductEntity>? products,
    String? selectedCategoryId,
    String? searchQuery,
    int? cartCount,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      products: products ?? this.products,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      searchQuery: searchQuery ?? this.searchQuery,
      cartCount: cartCount ?? this.cartCount,
      errorMessage: errorMessage,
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
        errorMessage,
      ];
}