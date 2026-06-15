import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/product_service.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc() : super(const ProductInitialState()) {
    on<FetchAllProductsEvent>(_onFetchAllProducts);
    on<FetchProductsByCategoryEvent>(_onFetchProductsByCategory);
    on<SearchProductsEvent>(_onSearchProducts);
    on<FetchProductByIdEvent>(_onFetchProductById);
  }

  Future<void> _onFetchAllProducts(
    FetchAllProductsEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(const ProductLoadingState());
    try {
      final products = await ProductService.getAllProducts();
      emit(ProductsLoadedState(products));
    } catch (e) {
      emit(ProductErrorState('Failed to load products: ${e.toString()}'));
    }
  }

  Future<void> _onFetchProductsByCategory(
    FetchProductsByCategoryEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(const ProductLoadingState());
    try {
      final products = await ProductService.getProductsByCategory(event.category);
      emit(ProductsLoadedState(products));
    } catch (e) {
      emit(ProductErrorState('Failed to load products: ${e.toString()}'));
    }
  }

  Future<void> _onSearchProducts(
    SearchProductsEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(const ProductLoadingState());
    try {
      final products = await ProductService.searchProducts(event.query);
      emit(ProductsLoadedState(products));
    } catch (e) {
      emit(ProductErrorState('Failed to search products: ${e.toString()}'));
    }
  }

  Future<void> _onFetchProductById(
    FetchProductByIdEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(const ProductDetailLoadingState());
    try {
      final product = await ProductService.getProductById(event.productId);
      if (product != null) {
        emit(ProductDetailLoadedState(product));
      } else {
        emit(const ProductDetailErrorState('Product not found'));
      }
    } catch (e) {
      emit(ProductDetailErrorState('Failed to load product: ${e.toString()}'));
    }
  }
}
