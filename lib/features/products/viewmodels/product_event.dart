abstract class ProductEvent {
  const ProductEvent();
}

class FetchAllProductsEvent extends ProductEvent {
  const FetchAllProductsEvent();
}

class FetchProductsByCategoryEvent extends ProductEvent {
  final String category;
  const FetchProductsByCategoryEvent(this.category);
}

class SearchProductsEvent extends ProductEvent {
  final String query;
  const SearchProductsEvent(this.query);
}

class FetchProductByIdEvent extends ProductEvent {
  final String productId;
  const FetchProductByIdEvent(this.productId);
}
