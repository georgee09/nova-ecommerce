import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../models/product_model.dart';

class PriceRow extends StatelessWidget {
  final ProductModel product;

  const PriceRow({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('\$${product.discountedPrice.toStringAsFixed(2)}', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: AppColors.primary)),
        if (product.discount != null && product.discount! > 0) ...[
          const SizedBox(width: 12),
          Text('\$${product.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, color: AppColors.textSecondary, decoration: TextDecoration.lineThrough)),
        ],
      ],
    );
  }
}
