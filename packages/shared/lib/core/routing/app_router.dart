import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../custom/not_found_screen.dart';

/// Factory creating a [GoRouter] for Student or Teacher app.
GoRouter buildAppRouter({
  required String initialLocation,
  required List<RouteBase> routes,
  GoRouterRedirect? redirect,
  Listenable? refreshListenable,
}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: routes,
    redirect: redirect,
    refreshListenable: refreshListenable,
    errorBuilder: (context, state) => const NotFoundScreen(),
  );
}

