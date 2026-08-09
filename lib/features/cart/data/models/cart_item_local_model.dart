import 'package:json_annotation/json_annotation.dart';

part 'cart_item_local_model.g.dart';

@JsonSerializable()
class CartItemLocalModel {
  final int? productId;
  final String? name;
  final String? imageUrl;
  final double? price;
  final int? quantity;

  CartItemLocalModel({
    this.productId,
    this.name,
    this.imageUrl,
    this.price,
    this.quantity,
  });

  CartItemLocalModel copyWith({int? quantity}) {
    return CartItemLocalModel(
      productId: productId,
      name: name,
      imageUrl: imageUrl,
      price: price,
      quantity: quantity ?? this.quantity,
    );
  }

  factory CartItemLocalModel.fromJson(Map<String, dynamic> json) =>
      _$CartItemLocalModelFromJson(json);

  Map<String, dynamic> toJson() => _$CartItemLocalModelToJson(this);
}