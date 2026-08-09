import 'cart_item_local_model.dart';

class SavedCartLocalModel {
  final String id;
  final String? date;
  final List<CartItemLocalModel> items;

  SavedCartLocalModel({
    required this.id,
    this.date,
    required this.items,
  });

  factory SavedCartLocalModel.fromJson(Map<String, dynamic> json) {
    return SavedCartLocalModel(
      id: json['id'].toString(),
      date: json['date'] as String?,
      items: (json['items'] as List<dynamic>? ?? [])
          .map((e) => CartItemLocalModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date,
        'items': items.map((e) => e.toJson()).toList(),
      };
}