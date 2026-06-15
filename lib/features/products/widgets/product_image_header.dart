import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../models/product_model.dart';

class ProductImageHeader extends StatelessWidget {
  final ProductModel product;
  final double height;

  const ProductImageHeader({super.key, required this.product, this.height = 300});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.network(
          product.imageUrl,
          fit: BoxFit.cover,
          width: double.infinity,
          height: height,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: height,
              color: AppColors.primary,
              child: const Center(child: Icon(Icons.image_not_supported_outlined, size: 64, color: Colors.white)),
            );
          },
        ),
        if (product.discount != null && product.discount! > 0)
          Positioned(
            top: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(8)),
              child: Text('Save ${product.discount!.toStringAsFixed(0)}%', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
            ),
          ),
      ],
    );
  }
}
