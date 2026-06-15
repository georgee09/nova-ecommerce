import 'dart:math';
import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  final double scrollOffset;

  const SectionTitle({
    super.key,
    required this.title,
    this.subtitle,
    this.scrollOffset = 0,
  });

  @override
  Widget build(BuildContext context) {
    final double offset = min(scrollOffset * 0.12, 18.0);
    return Transform.translate(
      offset: Offset(0, offset),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (subtitle != null)
            Text(
              subtitle!,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
        ],
      ),
    );
  }
}
