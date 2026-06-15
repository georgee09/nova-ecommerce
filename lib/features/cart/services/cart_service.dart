import '../models/cart_item_model.dart';
import '../../products/models/product_model.dart';

class CartService {
  static List<CartItemModel> fetchCartItems() {
    return [
      CartItemModel(
        product: ProductModel(
          id: 'p2',
          title: 'Noise Cancelling Headphones',
          description: 'Premium wireless headphones with active noise cancellation and rich bass.',
          category: 'Electronics',
          price: 149.00,
          rating: 4.6,
          reviews: 521,
          imageUrl: 'https://images.unsplash.com/photo-1518449077224-6d0b2dbb3c66?auto=format&fit=crop&w=800&q=80',
          stock: 8,
          discount: 10,
        ),
        quantity: 1,
      ),
      CartItemModel(
        product: ProductModel(
          id: 'p4',
          title: 'Travel Backpack',
          description: 'Durable travel backpack with multiple compartments and ergonomic support.',
          category: 'Fashion',
          price: 89.50,
          rating: 4.7,
          reviews: 267,
          imageUrl: 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=800&q=80',
          stock: 12,
          discount: 5,
        ),
        quantity: 2,
      ),
      CartItemModel(
        product: ProductModel(
          id: 'p5',
          title: 'Wireless Speaker',
          description: 'Portable Bluetooth speaker with 360-degree sound and water resistance.',
          category: 'Electronics',
          price: 99.90,
          rating: 4.4,
          reviews: 403,
          imageUrl: 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?auto=format&fit=crop&w=800&q=80',
          stock: 18,
        ),
        quantity: 1,
      ),
    ];
  }
}
