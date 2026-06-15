import '../models/product_model.dart';

abstract class ProductState {
  const ProductState();
}

class ProductInitialState extends ProductState {
  const ProductInitialState();
}

class ProductLoadingState extends ProductState {
  const ProductLoadingState();
}

class ProductsLoadedState extends ProductState {
  final List<ProductModel> products;
  const ProductsLoadedState(this.products);
}

class ProductErrorState extends ProductState {
  final String message;
  const ProductErrorState(this.message);
}

class ProductDetailLoadingState extends ProductState {
  const ProductDetailLoadingState();
}

class ProductDetailLoadedState extends ProductState {
  final ProductModel product;
  const ProductDetailLoadedState(this.product);
}

class ProductDetailErrorState extends ProductState {
  final String message;
  const ProductDetailErrorState(this.message);
}
