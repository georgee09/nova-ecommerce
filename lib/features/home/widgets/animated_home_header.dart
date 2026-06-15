import 'package:flutter/material.dart';
import '../widgets/home_header.dart';

class AnimatedHomeHeader extends StatelessWidget {
  final double opacity;
  final double translation;

  const AnimatedHomeHeader({
    super.key,
    required this.opacity,
    required this.translation,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, translation),
      child: Opacity(
        opacity: opacity,
        child: const HomeHeader(),
      ),
    );
  }
}
