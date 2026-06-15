import '../models/home_product_model.dart';
import '../services/home_service.dart';

class HomeViewModel {
  List<String> get categories => HomeService.categories;

  List<HomeProductModel> get featuredProducts => HomeService.featuredProducts();

  List<HomeProductModel> productsForCategory(String category) {
    return HomeService.productsForCategory(category);
  }
}
