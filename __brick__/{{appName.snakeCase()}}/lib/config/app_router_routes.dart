import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:{{appName.snakeCase()}}/features/main/screens/main_tab_screen.dart';
import 'package:{{appName.snakeCase()}}/features/main/screens/init_screen.dart';

part 'app_router_routes.g.dart';

@TypedGoRoute<MainTabRoute>(path: '/')
class MainTabRoute extends GoRouteData with $MainTabRoute {
  const MainTabRoute({this.tab = NavigationTab.home});

  final NavigationTab tab;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return MainTabScreen(tab: tab);
  }
}

@TypedGoRoute<InitRoute>(path: '/init')
class InitRoute extends GoRouteData with $InitRoute {
  const InitRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const InitScreen();
  }
}

class CustomTransitionRoute extends GoRouteData {
  const CustomTransitionRoute();

  // @override
  // Page<void> buildPage(BuildContext context, GoRouterState state) {
  //   return CustomTransitionPage(
  //     key: state.pageKey,
  //     child: build(context, state),
  //     transitionsBuilder: (context, animation, secondaryAnimation, child) {
  //       return FadeTransition(
  //         opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
  //         child: child,
  //       );
  //     },
  //   );
  // }
}
