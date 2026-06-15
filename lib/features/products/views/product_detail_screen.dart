import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../wishlist/services/wishlist_service.dart';
import '../../wishlist/views/wishlist_screen.dart';
import '../models/product_model.dart';
import '../widgets/product_image_header.dart';
import '../widgets/price_row.dart';
import '../widgets/stock_status.dart';
import '../widgets/quantity_selector.dart';
import '../widgets/primary_button.dart';
import '../widgets/outline_action_button.dart';

class ProductDetailScreen extends StatefulWidget {
  final ProductModel product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        title: const Text('Product Details'),
        elevation: 0,
        backgroundColor: AppColors.surfaceDark,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const WishlistScreen()),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image
              Container(
                width: double.infinity,
                height: 300,
                color: AppColors.surfaceDark,
                child: ProductImageHeader(product: product, height: 300),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceDark,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        product.category,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Title
                    Text(
                      product.title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimaryDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Rating and Reviews
                    Row(
                      children: [
                        Icon(Icons.star_rounded, size: 20, color: Colors.amber),
                        const SizedBox(width: 6),
                        Text(
                          '${product.rating}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '(${product.reviews} reviews)',
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondaryDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Divider
                    const Divider(color: AppColors.borderDark),
                    const SizedBox(height: 16),
                    // Price Section
                    PriceRow(product: product),
                    const SizedBox(height: 16),
                    // Stock Status
                    StockStatus(product: product),
                    const SizedBox(height: 24),
                    // Description
                    Text(
                      'Description',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product.description,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.textSecondaryDark,
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Quantity Selector
                    if (product.isInStock) ...[
                      Text(
                        'Quantity',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 12),
                      QuantitySelector(
                        quantity: _quantity,
                        onDecrement:
                            _quantity > 1
                                ? () => setState(() => _quantity--)
                                : null,
                        onIncrement:
                            _quantity < product.stock
                                ? () => setState(() => _quantity++)
                                : null,
                      ),
                      const SizedBox(height: 24),
                    ],
                    // Add to Cart Button
                    PrimaryButton(
                      label: product.isInStock ? 'Add to Cart' : 'Out of Stock',
                      onPressed:
                          product.isInStock
                              ? () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Added $_quantity ${product.title} to cart',
                                    ),
                                  ),
                                );
                              }
                              : null,
                    ),
                    const SizedBox(height: 12),
                    // Wishlist Button
                    OutlineActionButton(
                      onPressed: () {
                        WishlistService.addProduct(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Added to wishlist')),
                        );
                      },
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.favorite_outline),
                          SizedBox(width: 8),
                          Text('Add to Wishlist'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
