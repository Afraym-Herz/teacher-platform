import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../theme/dimensions.dart';
import 'shell_config.dart';
import 'shell_nav_list.dart';

/// Mobile (<600px) and Small Tablet (600-1200px) shell: app bar + drawer.
class MobileShellLayout extends ConsumerWidget {
  const MobileShellLayout({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(shellConfigProvider);
    final path = GoRouterState.of(context).uri.path;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          GoRouterState.of(context).uri.path == RoutesHelper.home(config)
              ? config.titleKey.tr()
              : _titleFor(config, path).tr(),
        ),
      ),
      drawer: Drawer(
        child: SafeArea(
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
              const Divider(height: 1),
              Expanded(
                child: ShellNavList(config: config, selectedPath: path),
              ),
            ],
          ),
        ),
      ),
      body: child,
    );
  }

  String _titleFor(ShellConfig config, String path) {
    for (final dest in config.destinations) {
      if (path == dest.route || path.startsWith('${dest.route}/')) {
        return dest.labelKey;
      }
    }
    return config.titleKey;
  }
}

/// Small helper so the shell can compare paths without importing app routers.
abstract final class RoutesHelper {
  static String home(ShellConfig config) => config.homeRoute;
}
