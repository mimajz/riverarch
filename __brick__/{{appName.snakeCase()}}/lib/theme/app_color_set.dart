import 'package:material_ui/material_ui.dart';

/// Color set for each emotion type
class AppColorSet {
  const AppColorSet({
    required this.background,
    required this.onBackground,
    required this.container,
    required this.onContainer,
    required this.gradient,
  });
  final Color background;
  final Color onBackground;
  final Color container;
  final Color onContainer;
  final LinearGradient gradient;

  static AppColorSet? lerp(AppColorSet? a, AppColorSet? b, double t) {
    if (a == null && b == null) {
      return null;
    }
    if (a == null) {
      return b;
    }
    if (b == null) {
      return a;
    }
    return AppColorSet(
      background: Color.lerp(a.background, b.background, t)!,
      onBackground: Color.lerp(a.onBackground, b.onBackground, t)!,
      container: Color.lerp(a.container, b.container, t)!,
      onContainer: Color.lerp(a.onContainer, b.onContainer, t)!,
      gradient: LinearGradient.lerp(a.gradient, b.gradient, t)!,
    );
  }
}
