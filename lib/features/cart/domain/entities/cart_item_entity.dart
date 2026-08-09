import 'package:equatable/equatable.dart';

class CartItemEntity extends Equatable {
  final int productId;
  final String name;
  final double price;
  final String imageUrl;
  final int quantity;

  const CartItemEntity({
    required this.productId,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.quantity,
  });

  CartItemEntity copyWith({int? quantity}) {
    return CartItemEntity(
      productId: productId,
      name: name,
      price: price,
      imageUrl: imageUrl,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props =>
      [productId, name, price, imageUrl, quantity];
}