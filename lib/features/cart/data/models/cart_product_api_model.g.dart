// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_product_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartProductApiModel _$CartProductApiModelFromJson(Map<String, dynamic> json) =>
    CartProductApiModel(
      productId: (json['productId'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CartProductApiModelToJson(
  CartProductApiModel instance,
) => <String, dynamic>{
  'productId': instance.productId,
  'quantity': instance.quantity,
};
