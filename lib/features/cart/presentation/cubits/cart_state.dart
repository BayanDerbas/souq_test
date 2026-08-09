part of 'cart_cubit.dart';

enum CartStatus { initial, loading, loaded, failure }

class CartState extends Equatable {
  final CartStatus status;
  final List<CartItemEntity> items;
  final List<SavedCartEntity> savedGroups;
  final CartTab selectedTab;
  final String? errorMessage;

  const CartState({
    this.status = CartStatus.initial,
    this.items = const [],
    this.savedGroups = const [],
    this.selectedTab = CartTab.current,
    this.errorMessage,
  });

  factory CartState.initial() => const CartState();

  double get totalPrice =>
      items.fold(0, (sum, item) => sum + (item.price * item.quantity));

  CartState copyWith({
    CartStatus? status,
    List<CartItemEntity>? items,
    List<SavedCartEntity>? savedGroups,
    CartTab? selectedTab,
    String? errorMessage,
  }) {
    return CartState(
      status: status ?? this.status,
      items: items ?? this.items,
      savedGroups: savedGroups ?? this.savedGroups,
      selectedTab: selectedTab ?? this.selectedTab,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props =>
      [status, items, savedGroups, selectedTab, errorMessage];
}