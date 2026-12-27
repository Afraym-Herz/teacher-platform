import 'package:flutter/material.dart';

/// Placeholder offline banner ready for UI implementation.
class ConnectivityBanner extends StatelessWidget {
  const ConnectivityBanner({super.key, required this.isOnline});

  final bool isOnline;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

