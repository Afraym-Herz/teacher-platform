import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/dimensions.dart';
import 'shell_config.dart';

/// Scrollable list of role-aware navigation destinations.
class ShellNavList extends StatelessWidget {
  const ShellNavList({
    super.key,
    required this.config,
    required this.selectedPath,
    this.onDestinationSelected,
  });

  final ShellConfig config;
  final String selectedPath;
  final ValueChanged<ShellDestination>? onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSM),
      children: [
        for (final dest in config.destinations)
          _NavTile(
            destination: dest,
            isSelected: _isSelected(dest.route, selectedPath),
            onTap: () {
              if (onDestinationSelected != null) {
                onDestinationSelected!(dest);
              } else {
                context.go(dest.route);
                if (Scaffold.maybeOf(context)?.hasDrawer ?? false) {
                  Navigator.of(context).pop();
                }
              }
            },
          ),
      ],
    );
  }

  bool _isSelected(String route, String current) =>
      current == route || (route != config.homeRoute && current.startsWith('$route/'));
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.destination,
    required this.isSelected,
    required this.onTap,
  });

  final ShellDestination destination;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(destination.icon),
      title: Text(destination.labelKey.tr()),
      selected: isSelected,
      selectedTileColor: scheme.primaryContainer.withValues(alpha: 0.5),
      selectedColor: scheme.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimensions.radiusMD),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: Dimensions.paddingMD,
      ),
      onTap: onTap,
    );
  }
}
