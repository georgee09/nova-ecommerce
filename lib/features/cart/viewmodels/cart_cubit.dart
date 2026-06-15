import 'package:bloc/bloc.dart';

import '../models/cart_item_model.dart';
import '../services/cart_service.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartState(items: CartService.fetchCartItems()));

  void incrementQuantity(String productId) {
    final updatedItems = state.items.map((item) {
      if (item.product.id != productId) return item;
      return CartItemModel(product: item.product, quantity: item.quantity + 1);
    }).toList();

    emit(state.copyWith(items: updatedItems));
  }

  void decrementQuantity(String productId) {
    final updatedItems = state.items.map((item) {
      if (item.product.id != productId) return item;
      final newQuantity = item.quantity - 1;
      return newQuantity > 0 ? CartItemModel(product: item.product, quantity: newQuantity) : item;
    }).where((item) => item.quantity > 0).toList();

    emit(state.copyWith(items: updatedItems));
  }

  void removeItem(String productId) {
    final updatedItems = state.items.where((item) => item.product.id != productId).toList();
    emit(state.copyWith(items: updatedItems));
  }
}
