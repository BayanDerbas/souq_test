import 'package:json_annotation/json_annotation.dart';
import 'cart_product_model.dart';

part 'cart_request_model.g.dart';

@JsonSerializable()
class CartRequestModel {
  final int? userId;
  final String? date;
  final List<CartProductModel>? products;

  CartRequestModel({this.userId, this.date, this.products});

  factory CartRequestModel.fromJson(Map<String, dynamic> json) =>
      _$CartRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$CartRequestModelToJson(this);
}