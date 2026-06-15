import '../models/product_model.dart';

class ProductService {
  static final List<ProductModel> _products = [
    ProductModel(
      id: 'p1',
      title: 'Classic Sneakers',
      description: 'Comfortable and stylish sneakers perfect for everyday wear. Premium materials with excellent cushioning.',
      category: 'Fashion',
      price: 79.99,
      rating: 4.8,
      reviews: 342,
      imageUrl:
          'https://images.unsplash.com/photo-1528701800489-20e9db2c9b63?auto=format&fit=crop&w=800&q=80',
      stock: 15,
    ),
    ProductModel(
      id: 'p2',
      title: 'Noise Cancelling Headphones',
      description:
          'Premium wireless headphones with active noise cancellation. 30-hour battery life and superior sound quality.',
      category: 'Electronics',
      price: 149.00,
      rating: 4.6,
      reviews: 521,
      imageUrl:
          'https://images.unsplash.com/photo-1518449077224-6d0b2dbb3c66?auto=format&fit=crop&w=800&q=80',
      stock: 8,
      discount: 10,
    ),
    ProductModel(
      id: 'p3',
      title: 'Modern Lamp',
      description: 'Contemporary design lamp with adjustable brightness. Energy-efficient LED technology.',
      category: 'Home',
      price: 59.99,
      rating: 4.5,
      reviews: 189,
      imageUrl:
          'https://images.unsplash.com/photo-1519710164239-da123dc03ef4?auto=format&fit=crop&w=800&q=80',
      stock: 22,
    ),
    ProductModel(
      id: 'p4',
      title: 'Travel Backpack',
      description:
          'Durable travel backpack with multiple compartments. Weather-resistant material with ergonomic design.',
      category: 'Fashion',
      price: 89.50,
      rating: 4.7,
      reviews: 267,
      imageUrl:
          'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=800&q=80',
      stock: 12,
      discount: 5,
    ),
    ProductModel(
      id: 'p5',
      title: 'Wireless Speaker',
      description: 'Portable Bluetooth speaker with 360-degree sound. Water-resistant with 12-hour battery.',
      category: 'Electronics',
      price: 99.90,
      rating: 4.4,
      reviews: 403,
      imageUrl:
          'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?auto=format&fit=crop&w=800&q=80',
      stock: 18,
    ),
    ProductModel(
      id: 'p6',
      title: 'Organic Skincare Set',
      description:
          'Complete skincare collection with organic ingredients. Dermatologist-tested and cruelty-free products.',
      category: 'Beauty',
      price: 49.99,
      rating: 4.9,
      reviews: 612,
      imageUrl:
          'https://images.unsplash.com/photo-1501004318641-b39e6451bec6?auto=format&fit=crop&w=800&q=80',
      stock: 30,
    ),
    ProductModel(
      id: 'p7',
      title: 'Stainless Steel Watch',
      description: 'Elegant analog watch with premium stainless steel. Water-resistant with sapphire crystal.',
      category: 'Fashion',
      price: 129.99,
      rating: 4.8,
      reviews: 298,
      imageUrl:
          'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=800&q=80',
      stock: 10,
      discount: 15,
    ),
    ProductModel(
      id: 'p8',
      title: 'USB-C Charging Cable',
      description: 'High-speed USB-C cable with reinforced connectors. Supports fast charging up to 100W.',
      category: 'Electronics',
      price: 19.99,
      rating: 4.3,
      reviews: 845,
      imageUrl:
          'https://images.unsplash.com/photo-1621259231424-e9eef76f4d13?auto=format&fit=crop&w=800&q=80',
      stock: 50,
    ),
  ];

  // Simulate API delay
  static Future<List<ProductModel>> getAllProducts() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _products;
  }

  static Future<List<ProductModel>> getProductsByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (category == 'All') {
      return _products;
    }
    return _products.where((product) => product.category == category).toList();
  }

  static Future<ProductModel?> getProductById(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  static Future<List<ProductModel>> searchProducts(String query) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final lowerQuery = query.toLowerCase();
    return _products
        .where((product) =>
            product.title.toLowerCase().contains(lowerQuery) ||
            product.description.toLowerCase().contains(lowerQuery) ||
            product.category.toLowerCase().contains(lowerQuery))
        .toList();
  }

  static List<String> get categories => ['All', 'Fashion', 'Electronics', 'Home', 'Beauty'];
}
