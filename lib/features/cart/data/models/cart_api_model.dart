import 'package:json_annotation/json_annotation.dart';
import 'cart_product_api_model.dart';

part 'cart_api_model.g.dart';

@JsonSerializable()
class CartApiModel {
  final int? id;
  final int? userId;
  final String? date;
  final List<CartProductApiModel>? products;

  CartApiModel({this.id, this.userId, this.date, this.products});

  factory CartApiModel.fromJson(Map<String, dynamic> json) =>
      _$CartApiModelFromJson(json);

  Map<String, dynamic> toJson() => _$CartApiModelToJson(this);
}