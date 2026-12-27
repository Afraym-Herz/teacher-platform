import 'package:flutter/material.dart';

/// Placeholder feature header ready for UI implementation.
class AppFeatureHeader extends StatelessWidget {
  const AppFeatureHeader({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

