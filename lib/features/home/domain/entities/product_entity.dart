import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final int? id;
  final String name;
  final double price;
  final String imageUrl;
  final double rating;
  final String? category;

  const ProductEntity({
    this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.rating,
    this.category,
  });

  @override
  List<Object?> get props => [id, name, price, imageUrl, rating, category];
}