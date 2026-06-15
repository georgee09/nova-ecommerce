import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';
import '../viewmodels/product_bloc.dart';
import '../viewmodels/product_event.dart';
import '../viewmodels/product_state.dart';
import '../widgets/category_filter.dart';
import '../widgets/error_display.dart';
import '../widgets/product_grid.dart';
import '../widgets/search_field.dart';
import 'product_detail_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  late ProductBloc _productBloc;
  String _selectedCategory = 'All';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _productBloc = ProductBloc();
    _productBloc.add(const FetchAllProductsEvent());
  }

  @override
  void dispose() {
    _productBloc.close();
    _searchController.dispose();
    super.dispose();
  }

  void _handleCategoryChange(String category) {
    setState(() {
      _selectedCategory = category;
      _searchController.clear();
    });
    _productBloc.add(FetchProductsByCategoryEvent(category));
  }

  void _handleSearch(String query) {
    if (query.isEmpty) {
      _productBloc.add(FetchProductsByCategoryEvent(_selectedCategory));
    } else {
      _productBloc.add(SearchProductsEvent(query));
    }
  }

  void _navigateToProductDetail(ProductModel product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        title: const Text('Products'),
        elevation: 0,
        backgroundColor: AppColors.surfaceDark,
        foregroundColor: AppColors.textPrimaryDark,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchField(
              controller: _searchController,
              onChanged: _handleSearch,
              onClear: () {
                _searchController.clear();
                _handleSearch('');
              },
            ),
          ),
          // Category Filter
          CategoryFilter(
            categories: ProductService.categories,
            selectedCategory: _selectedCategory,
            onCategoryChanged: _handleCategoryChange,
          ),
          // Products Grid
          Expanded(
            child: BlocBuilder<ProductBloc, ProductState>(
              bloc: _productBloc,
              builder: (context, state) {
                if (state is ProductLoadingState) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  );
                } else if (state is ProductsLoadedState) {
                  return ProductGrid(
                    products: state.products,
                    onProductTap: _navigateToProductDetail,
                  );
                } else if (state is ProductErrorState) {
                  return ErrorDisplay(
                    message: state.message,
                    onRetry: () {
                      _productBloc.add(
                        FetchProductsByCategoryEvent(_selectedCategory),
                      );
                    },
                  );
                } else {
                  return const Center(
                    child: Text('No products available'),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
