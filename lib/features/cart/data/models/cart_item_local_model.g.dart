// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_item_local_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartItemLocalModel _$CartItemLocalModelFromJson(Map<String, dynamic> json) =>
    CartItemLocalModel(
      productId: (json['productId'] as num?)?.toInt(),
      name: json['name'] as String?,
      imageUrl: json['imageUrl'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      quantity: (json['quantity'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CartItemLocalModelToJson(CartItemLocalModel instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'name': instance.name,
      'imageUrl': instance.imageUrl,
      'price': instance.price,
      'quantity': instance.quantity,
    };
