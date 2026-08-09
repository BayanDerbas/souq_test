import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final int id;
  final String name;
  final String category;
  final double price;
  final double? oldPrice;
  final String description;
  final String imageUrl;
  final double rating;
  final int ratingCount;
  final int stockCount;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    this.oldPrice,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.ratingCount,
    required this.stockCount,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        category,
        price,
        oldPrice,
        description,
        imageUrl,
        rating,
        ratingCount,
        stockCount,
      ];
}