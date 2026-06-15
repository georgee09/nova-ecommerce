import '../models/home_product_model.dart';

class HomeService {
  static const List<String> categories = [
    'All',
    'Fashion',
    'Electronics',
    'Home',
    'Beauty',
  ];

  static final List<HomeProductModel> products = [
    HomeProductModel(
      id: 'p1',
      title: 'Classic Sneakers',
      category: 'Fashion',
      price: 79.99,
      rating: 4.8,
      imageUrl: 'https://images.unsplash.com/photo-1528701800489-20e9db2c9b63?auto=format&fit=crop&w=800&q=80',
      isFeatured: true,
    ),
    HomeProductModel(
      id: 'p2',
      title: 'Noise Cancelling Headphones',
      category: 'Electronics',
      price: 149.00,
      rating: 4.6,
      imageUrl: 'https://images.unsplash.com/photo-1518449077224-6d0b2dbb3c66?auto=format&fit=crop&w=800&q=80',
      isFeatured: true,
    ),
    HomeProductModel(
      id: 'p3',
      title: 'Modern Lamp',
      category: 'Home',
      price: 59.99,
      rating: 4.5,
      imageUrl: 'https://images.unsplash.com/photo-1519710164239-da123dc03ef4?auto=format&fit=crop&w=800&q=80',
    ),
    HomeProductModel(
      id: 'p4',
      title: 'Travel Backpack',
      category: 'Fashion',
      price: 89.50,
      rating: 4.7,
      imageUrl: 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=800&q=80',
    ),
    HomeProductModel(
      id: 'p5',
      title: 'Wireless Speaker',
      category: 'Electronics',
      price: 99.90,
      rating: 4.4,
      imageUrl: 'https://images.unsplash.com/photo-1518449077224-6d0b2dbb3c66?auto=format&fit=crop&w=800&q=80',
    ),
    HomeProductModel(
      id: 'p6',
      title: 'Organic Skincare Set',
      category: 'Beauty',
      price: 49.99,
      rating: 4.9,
      imageUrl: 'https://images.unsplash.com/photo-1501004318641-b39e6451bec6?auto=format&fit=crop&w=800&q=80',
    ),
  ];

  static List<HomeProductModel> featuredProducts() {
    return products.where((product) => product.isFeatured).toList();
  }

  static List<HomeProductModel> productsForCategory(String category) {
    if (category == 'All') {
      return products;
    }
    return products.where((product) => product.category == category).toList();
  }
}
