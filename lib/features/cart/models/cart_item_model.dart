import 'package:equatable/equatable.dart';

import '../../products/models/product_model.dart';

class CartItemModel extends Equatable {
  final ProductModel product;
  final int quantity;

  const CartItemModel({required this.product, required this.quantity});

  double get total => product.discountedPrice * quantity;

  @override
  List<Object?> get props => [product.id, quantity];
}
