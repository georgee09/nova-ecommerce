import 'package:flutter/material.dart';

class OnboardingTextButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const OnboardingTextButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: Colors.white70,
        textStyle: const TextStyle(fontSize: 14),
      ),
      child: Text(label),
    );
  }
}
