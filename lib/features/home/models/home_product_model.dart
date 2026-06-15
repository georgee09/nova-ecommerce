class HomeProductModel {
  final String id;
  final String title;
  final String category;
  final double price;
  final double rating;
  final String imageUrl;
  final bool isFeatured;

  HomeProductModel({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.rating,
    required this.imageUrl,
    this.isFeatured = false,
  });
}
