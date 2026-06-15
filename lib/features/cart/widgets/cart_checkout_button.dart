import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class CartCheckoutButton extends StatelessWidget {
  final bool enabled;
  final VoidCallback onPressed;

  const CartCheckoutButton({super.key, required this.enabled, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: enabled ? onPressed : null,
      child: const Text('Proceed to Checkout', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
    );
  }
}
