import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../viewmodels/cart_state.dart';

class CartSummaryCard extends StatelessWidget {
  final CartState state;

  const CartSummaryCard({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Order Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimaryDark)),
          const SizedBox(height: 16),
          _buildPriceRow('Subtotal', state.subtotal),
          const SizedBox(height: 12),
          _buildPriceRow('Shipping', state.shippingFee),
          const SizedBox(height: 12),
          _buildPriceRow('Discount', -state.discount),
          const SizedBox(height: 16),
          const Divider(color: AppColors.borderDark),
          const SizedBox(height: 16),
          _buildPriceRow('Total', state.total, isTotal: true),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, double amount, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
            color: AppColors.textSecondaryDark,
          ),
        ),
        Text(
          '\$${amount.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
            color: isTotal ? AppColors.textPrimaryDark : AppColors.textSecondaryDark,
          ),
        ),
      ],
    );
  }
}
