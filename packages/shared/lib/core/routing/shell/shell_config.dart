import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Navigation entry rendered by the adaptive shell.
class ShellDestination {
  const ShellDestination({
    required this.route,
    required this.labelKey,
    required this.icon,
  });

  final String route;
  final String labelKey;
  final IconData icon;
}

/// App-specific shell destinations and title, overridden in each app root.
class ShellConfig {
  const ShellConfig({
    required this.titleKey,
    required this.homeRoute,
    required this.destinations,
  });

  final String titleKey;
  final String homeRoute;
  final List<ShellDestination> destinations;
}

/// Default empty config; `apps/student` and `apps/teacher` override it.
final shellConfigProvider = Provider<ShellConfig>(
  (_) => const ShellConfig(
    titleKey: 'app_name_student',
    homeRoute: '/',
    destinations: [],
  ),
);
