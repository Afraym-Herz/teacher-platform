import 'package:flutter/material.dart';

/// Placeholder shell for Mobile (<600px) and Small Tablet (600-1200px).
/// UI (app bar + drawer) will be implemented in the UI phase.
class MobileShellLayout extends StatelessWidget {
  const MobileShellLayout({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}

