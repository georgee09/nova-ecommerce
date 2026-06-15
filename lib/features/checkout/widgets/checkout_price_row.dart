import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class CheckoutPriceRow extends StatelessWidget {
  final String label;
  final double amount;
  final bool isTotal;

  const CheckoutPriceRow({
    super.key,
    required this.label,
    required this.amount,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 18 : 14,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.normal,
            color: AppColors.textSecondaryDark,
          ),
        ),
        Text(
          '${amount < 0 ? '-' : ''}\$${amount.abs().toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: isTotal ? 18 : 14,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.normal,
            color: isTotal ? AppColors.primary : AppColors.textSecondaryDark,
          ),
        ),
      ],
    );
  }
}
