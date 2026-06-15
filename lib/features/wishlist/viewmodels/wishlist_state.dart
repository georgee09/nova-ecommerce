import 'package:equatable/equatable.dart';
import '../../products/models/product_model.dart';

class WishlistState extends Equatable {
  final List<ProductModel> items;

  const WishlistState({required this.items});

  factory WishlistState.initial() => const WishlistState(items: []);

  WishlistState copyWith({List<ProductModel>? items}) {
    return WishlistState(items: items ?? this.items);
  }

  @override
  List<Object?> get props => [items];
}
