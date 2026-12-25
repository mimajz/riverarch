import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:{{appName.snakeCase()}}/config/app_router_controller.dart';
import 'package:{{appName.snakeCase()}}/config/app_router_routes.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

final navigatorKey = GlobalKey<NavigatorState>(debugLabel: 'routerKey');

@riverpod
GoRouter appRouter(Ref ref) {
  // Get Account Service
  final notifier = ref.watch(appRouterControllerProvider.notifier);

  return GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: '/init',
    redirect: notifier.redirect,
    refreshListenable: notifier,
    routes: $appRoutes,
  );
}
