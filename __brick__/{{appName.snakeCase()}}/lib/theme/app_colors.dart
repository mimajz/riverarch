import 'package:material_ui/material_ui.dart';
import 'package:{{appName.snakeCase()}}/theme/app_color_set.dart';

class AppColors extends ThemeExtension<AppColors> {
  AppColors({required this.blue});
  final AppColorSet blue;

  @override
  ThemeExtension<AppColors> copyWith({AppColorSet? blue}) {
    return AppColors(blue: blue ?? this.blue);
  }

  @override
  ThemeExtension<AppColors> lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) {
      return this;
    }
    return AppColors(blue: AppColorSet.lerp(blue, other.blue, t)!);
  }
}

class AppColorsLight {
  // Blue Colors
  static const Color blueBase = Color(0xFF89CFF0);
  static const Color blueDark = Color(0xFF6DB5DB);
  static const Color blueLight = Color(0xFFA2D9F7);
  static const Color blueContainer = Color(0xFFE0F3FC);
  static const AppColorSet blue = AppColorSet(
    background: blueBase,
    onBackground: Colors.black,
    container: blueContainer,
    onContainer: blueDark,
    gradient: blueGradient,
  );

  // Linear Gradients
  static const blueGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [blueLight, blueBase, blueDark],
    stops: [0.0, 0.5, 1.0],
  );
}

class AppColorsDark {
  // Blue Colors (Dark Mode)
  static const Color blueBase = Color(0xFF5FAAD9);
  static const Color blueDark = Color(0xFF4785B0);
  static const Color blueLight = Color(0xFF7DBFED);
  static const Color blueContainer = Color(0xFF1A3B55);
  static const AppColorSet blue = AppColorSet(
    background: blueBase,
    onBackground: Colors.white,
    container: blueContainer,
    onContainer: blueLight,
    gradient: blueGradient,
  );

  // Linear Gradients
  static const blueGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [blueLight, blueBase, blueDark],
    stops: [0.0, 0.5, 1.0],
  );
}
