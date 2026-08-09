import 'package:equatable/equatable.dart';
import 'cart_item_entity.dart';

class SavedCartEntity extends Equatable {
  final String id; 
  final String? ownerLabel; 
  final String? date;
  final List<CartItemEntity> items;

  const SavedCartEntity({
    required this.id,
    this.ownerLabel,
    this.date,
    required this.items,
  });

  double get totalPrice =>
      items.fold(0, (sum, item) => sum + (item.price * item.quantity));

  int get totalCount =>
      items.fold(0, (sum, item) => sum + item.quantity);

  @override
  List<Object?> get props => [id, ownerLabel, date, items];
}