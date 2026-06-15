class ProductModel {
  final String id;
  final String title;
  final String description;
  final double price;
  final double rating;
  final int reviews;
  final String imageUrl;
  final String category;
  final int stock;
  final double? discount;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.imageUrl,
    required this.category,
    required this.stock,
    this.discount,
  });

  double get discountedPrice {
    if (discount == null || discount == 0) return price;
    return price * (1 - (discount! / 100));
  }

  bool get isInStock => stock > 0;
}
