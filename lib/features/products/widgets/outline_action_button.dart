import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class OutlineActionButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;

  const OutlineActionButton({
    super.key,
    required this.child,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: AppColors.primary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
      onPressed: onPressed,
      child: child,
    );
  }
}
