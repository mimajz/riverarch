import 'package:material_ui/material_ui.dart';
import 'package:{{appName.snakeCase()}}/theme/app_colors.dart';
import 'package:{{appName.snakeCase()}}/theme/app_theme.dart';

extension ContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  Brightness get brightness => Theme.of(this).brightness;
  bool get isDark => brightness == Brightness.dark;

  double get safeAreaBottom => MediaQuery.of(this).padding.bottom;

  // Theme extensions
  AppGradients get gradients => theme.extension<AppGradients>()!;
  AppColors get appColors => theme.extension<AppColors>()!;

  DefaultTextStyle get defaultTextStyle => DefaultTextStyle.of(this);
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  NavigatorState get navigator => Navigator.of(this);
  FocusScopeNode get focusScope => FocusScope.of(this);
  ScaffoldState get scaffold => Scaffold.of(this);
  ScaffoldMessengerState get scaffoldMessenger => ScaffoldMessenger.of(this);

  void unfocus() => FocusScope.of(this).unfocus();
}
