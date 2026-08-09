import 'package:json_annotation/json_annotation.dart';

part 'cart_product_api_model.g.dart';

@JsonSerializable()
class CartProductApiModel {
  final int? productId;
  final int? quantity;

  CartProductApiModel({this.productId, this.quantity});

  factory CartProductApiModel.fromJson(Map<String, dynamic> json) =>
      _$CartProductApiModelFromJson(json);

  Map<String, dynamic> toJson() => _$CartProductApiModelToJson(this);
}