import '../../products/models/product_model.dart';

class WishlistService {
  static final List<ProductModel> _favoriteProducts = [];

  static List<ProductModel> fetchWishlistItems() {
    return List.unmodifiable(_favoriteProducts);
  }

  static bool isFavorite(String productId) {
    return _favoriteProducts.any((product) => product.id == productId);
  }

  static void addProduct(ProductModel product) {
    if (!isFavorite(product.id)) {
      _favoriteProducts.add(product);
    }
  }

  static void removeProduct(String productId) {
    _favoriteProducts.removeWhere((product) => product.id == productId);
  }
}
