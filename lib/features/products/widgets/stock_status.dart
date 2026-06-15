import 'package:flutter/material.dart';
import '../models/product_model.dart';

class StockStatus extends StatelessWidget {
  final ProductModel product;

  const StockStatus({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(product.isInStock ? Icons.check_circle : Icons.cancel, color: product.isInStock ? Colors.green : Colors.red, size: 20),
        const SizedBox(width: 8),
        Text(product.isInStock ? '${product.stock} in stock' : 'Out of Stock', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: product.isInStock ? Colors.green : Colors.red)),
      ],
    );
  }
}
