import 'package:equatable/equatable.dart';

import '../models/cart_item_model.dart';

class CartState extends Equatable {
  final List<CartItemModel> items;

  const CartState({this.items = const []});

  double get subtotal => items.fold(0, (sum, item) => sum + item.total);

  double get shippingFee => items.isEmpty ? 0 : 12.00;

  double get discount => items.isEmpty ? 0 : 10.00;

  double get total => items.isEmpty ? 0 : subtotal + shippingFee - discount;

  CartState copyWith({List<CartItemModel>? items}) {
    return CartState(items: items ?? this.items);
  }

  @override
  List<Object?> get props => [items];
}
