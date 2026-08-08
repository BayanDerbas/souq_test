class ProductModel {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final double rating;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    this.rating = 0,
  });
}
