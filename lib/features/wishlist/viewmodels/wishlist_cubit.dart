import 'package:bloc/bloc.dart';
import '../../products/models/product_model.dart';
import '../services/wishlist_service.dart';
import 'wishlist_state.dart';

class WishlistCubit extends Cubit<WishlistState> {
  WishlistCubit()
    : super(WishlistState(items: WishlistService.fetchWishlistItems()));

  void refresh() {
    emit(WishlistState(items: WishlistService.fetchWishlistItems()));
  }

  void addProduct(ProductModel product) {
    WishlistService.addProduct(product);
    emit(WishlistState(items: WishlistService.fetchWishlistItems()));
  }

  void removeProduct(String productId) {
    WishlistService.removeProduct(productId);
    emit(WishlistState(items: WishlistService.fetchWishlistItems()));
  }
}
