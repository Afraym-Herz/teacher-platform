import 'package:flutter/material.dart';

/// Placeholder card container ready for UI implementation.
class AppSectionCard extends StatelessWidget {
  const AppSectionCard({super.key, required this.child, this.title});

  final Widget child;
  final String? title;

  @override
  Widget build(BuildContext context) => child;
}

