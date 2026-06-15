import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class QuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;

  const QuantitySelector({super.key, required this.quantity, this.onIncrement, this.onDecrement});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onDecrement,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(8)),
            child: const Center(child: Icon(Icons.remove)),
          ),
        ),
        const SizedBox(width: 16),
        Container(
          width: 80,
          height: 44,
          decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(8)),
          child: Center(child: Text(quantity.toString(), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600))),
        ),
        const SizedBox(width: 16),
        GestureDetector(
          onTap: onIncrement,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(8)),
            child: const Center(child: Icon(Icons.add)),
          ),
        ),
      ],
    );
  }
}
