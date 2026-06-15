import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class CheckoutConfirmationCard extends StatelessWidget {
  const CheckoutConfirmationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderDark),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Icon(Icons.check_circle_outline, color: AppColors.primary, size: 36),
          SizedBox(height: 16),
          Text(
            'Success!',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Your order is confirmed and will be shipped soon. Thank you for shopping with Nova.',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondaryDark,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
