import 'package:json_annotation/json_annotation.dart';
import 'cart_product_model.dart';

part 'cart_response_model.g.dart';

@JsonSerializable()
class CartResponseModel {
  final int? id;
  final int? userId;
  final String? date;
  final List<CartProductModel>? products;

  CartResponseModel({this.id, this.userId, this.date, this.products});

  factory CartResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CartResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CartResponseModelToJson(this);
}