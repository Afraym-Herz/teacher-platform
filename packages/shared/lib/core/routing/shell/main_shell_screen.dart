import 'package:flutter/material.dart';

import '../../responsive/adaptive_layout.dart';
import 'mobile_shell_layout.dart';
import 'tablet_shell_layout.dart';

/// Top-level adaptive shell wired to Mobile, Small Tablet, and Large Tablet.
class MainShellScreen extends StatelessWidget {
  const MainShellScreen({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
      mobileLayout: (_) => MobileShellLayout(child: child),
      smallTabletLayout: (_) => MobileShellLayout(child: child),
      largeTabletLayout: (_) => TabletShellLayout(child: child),
    );
  }
}

