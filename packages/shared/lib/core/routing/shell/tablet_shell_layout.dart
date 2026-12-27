import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../theme/dimensions.dart';
import 'shell_config.dart';
import 'shell_nav_list.dart';

/// Large Tablet (1200-1400px) shell with persistent side panel, no drawer.
class TabletShellLayout extends ConsumerWidget {
  const TabletShellLayout({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(shellConfigProvider);
    final path = GoRouterState.of(context).uri.path;
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            SizedBox(
              width: Dimensions.sidePanelWidth,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerLow,
                  border: BorderDirectional(
                    end: BorderSide(color: Theme.of(context).dividerColor),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(Dimensions.paddingMD),
                      child: Text(
                        config.titleKey.tr(),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    Expanded(
                      child: ShellNavList(config: config, selectedPath: path),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}
