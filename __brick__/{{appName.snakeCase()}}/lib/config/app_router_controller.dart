// GoRouter's redirect callback receives a BuildContext by design.
// ignore_for_file: avoid_build_context_in_providers
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router_controller.g.dart';

@riverpod
class AppRouterController extends _$AppRouterController implements Listenable {
  VoidCallback? _routerListener;

  @override
  Future<void> build() async {
    // Initialize the controller without triggering rebuilds
    // The router will handle state changes through the redirect method
  }

  String? redirect(BuildContext context, GoRouterState state) {
    return null;
  }

  /// Adds [GoRouter]'s listener as specified by its [Listenable].
  /// GoRouteInformationProvider uses this method on creation to handle its
  /// internal [ChangeNotifier].
  /// Check out the internal implementation of [GoRouter] and
  /// GoRouteInformationProvider to see this in action.
  @override
  void addListener(VoidCallback listener) {
    _routerListener = listener;
  }

  /// Removes [GoRouter]'s listener as specified by its [Listenable].
  /// GoRouteInformationProvider uses this method when disposing,
  /// so that it removes its callback when destroyed.
  /// Check out the internal implementation of [GoRouter] and
  /// GoRouteInformationProvider to see this in action.
  @override
  void removeListener(VoidCallback listener) {
    _routerListener = null;
  }

  /// Notifies listeners when the router should refresh
  void notifyListeners() {
    _routerListener?.call();
  }
}
