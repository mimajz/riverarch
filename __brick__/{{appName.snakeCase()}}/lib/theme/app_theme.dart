import 'package:material_ui/material_ui.dart';
import 'package:{{appName.snakeCase()}}/core/extensions/context_extensions.dart';
import 'package:{{appName.snakeCase()}}/theme/app_colors.dart';
import 'package:{{appName.snakeCase()}}/theme/font_utils.dart';

class AppTheme {
  /// Get the light theme configuration
  static ThemeData get lightTheme {
    final colorScheme = _getLightColorScheme();

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      brightness: Brightness.light,

      // Apply the color scheme to various components
      appBarTheme: _getAppBarTheme(colorScheme),
      cardTheme: _getCardTheme(),
      elevatedButtonTheme: _getElevatedButtonTheme(colorScheme),
      outlinedButtonTheme: _getOutlinedButtonTheme(colorScheme),
      textButtonTheme: _getTextButtonTheme(colorScheme),
      inputDecorationTheme: _getInputDecorationTheme(colorScheme),
      navigationBarTheme: _getNavigationBarTheme(colorScheme),
      floatingActionButtonTheme: _getFloatingActionButtonTheme(colorScheme),
      chipTheme: _getChipTheme(colorScheme),
      // fontFamily: 'SourGummy',
      textTheme: _getTextTheme(),
      snackBarTheme: _getSnackBarTheme(colorScheme),

      // Add our custom extensions
      extensions: [
        AppGradients(
          primary: _createGradient(
            const Color(0xFF78CCEE),
            const Color(0xFF5CB3F8),
          ),
          secondary: _createGradient(
            const Color(0xFF7DDDB5),
            const Color(0xFF5AC8A8),
          ),
          tertiary: _createGradient(
            const Color(0xFFFF9F87),
            const Color(0xFFFF8570),
          ),
        ),
        AppColors(blue: AppColorsLight.blue),
      ],
    );
  }

  /// Get the dark theme configuration
  static ThemeData get darkTheme {
    final colorScheme = _getDarkColorScheme();

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      brightness: Brightness.dark,

      // Apply the color scheme to various components
      appBarTheme: _getAppBarTheme(colorScheme),
      cardTheme: _getCardTheme(),
      elevatedButtonTheme: _getElevatedButtonTheme(colorScheme),
      outlinedButtonTheme: _getOutlinedButtonTheme(colorScheme),
      textButtonTheme: _getTextButtonTheme(colorScheme),
      inputDecorationTheme: _getInputDecorationTheme(colorScheme),
      navigationBarTheme: _getNavigationBarTheme(colorScheme),
      floatingActionButtonTheme: _getFloatingActionButtonTheme(colorScheme),
      chipTheme: _getChipTheme(colorScheme),
      // fontFamily: 'SourGummy',
      textTheme: _getTextTheme(),
      snackBarTheme: _getSnackBarTheme(colorScheme),

      // Add our custom extensions
      extensions: [
        AppGradients(
          primary: _createGradient(
            const Color(0xFF5CB3F8),
            const Color(0xFF4A9DE0),
          ),
          secondary: _createGradient(
            const Color(0xFF5AC8A8),
            const Color(0xFF48B696),
          ),
          tertiary: _createGradient(
            const Color(0xFFFF8570),
            const Color(0xFFE57762),
          ),
        ),
        AppColors(blue: AppColorsDark.blue),
      ],
    );
  }

  // Define the light color scheme
  static ColorScheme _getLightColorScheme() {
    return ColorScheme(
      // Primary - Soft sky blue
      primary: const Color(0xFF78CCEE),
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFE0F4FD),
      onPrimaryContainer: const Color(0xFF0A4F6B),

      // Secondary - Soft mint green
      secondary: const Color(0xFF7DDDB5),
      onSecondary: Colors.white,
      secondaryContainer: const Color(0xFFE0F8EF),
      onSecondaryContainer: const Color(0xFF0A5B3E),

      // Tertiary - Soft coral (replacing lavender)
      tertiary: const Color(0xFFFF9F87),
      onTertiary: Colors.white,
      tertiaryContainer: const Color(0xFFFFE8E2),
      onTertiaryContainer: const Color(0xFF601F10),

      // Error - Muted rose (less alarming than pure red)
      error: const Color(0xFFD9777A),
      onError: Colors.white,
      errorContainer: const Color(0xFFFCE9F0),
      onErrorContainer: const Color(0xFF6B2A45),
      surface: const Color(0xFFEFF3FA),
      onSurface: const Color(0xFF2A2B3D),

      // Surface Variant
      surfaceContainer: const Color(0xFFFFFFFF),
      surfaceContainerHighest: const Color(0xFFEFF3FA),
      onSurfaceVariant: const Color(0xFF5B6377),
      outline: const Color(0xFFA0AEBD),
      outlineVariant: const Color(0xFFDAE2EC),

      // Scrim
      scrim: Colors.black.withValues(alpha: 0.3),

      // Brightness
      brightness: Brightness.light,

      // Shadow (not officially part of ColorScheme but useful for our extensions)
      shadow: Colors.black.withValues(alpha: 0.6),

      // Inversions
      inversePrimary: const Color(0xFF5CB3F8),
      inverseSurface: const Color(0xFF2A2B3D),
      onInverseSurface: Colors.white,
    );
  }

  // Define the dark color scheme
  static ColorScheme _getDarkColorScheme() {
    return const ColorScheme(
      // Primary - Darker sky blue
      primary: Color(0xFF5CB3F8),
      onPrimary: Colors.black,
      primaryContainer: Color(0xFF1A2A38),
      onPrimaryContainer: Color(0xFFD6EFFF),

      // Secondary - Darker mint green
      secondary: Color(0xFF5AC8A8),
      onSecondary: Colors.black,
      secondaryContainer: Color(0xFF1A2E28),
      onSecondaryContainer: Color(0xFFD6F5E9),

      // Tertiary - Darker coral
      tertiary: Color(0xFFE57762),
      onTertiary: Colors.black,
      tertiaryContainer: Color(0xFF38201C),
      onTertiaryContainer: Color(0xFFFFE8E2),

      // Error - Darker rose
      error: Color(0xFFD9779C),
      onError: Colors.black,
      errorContainer: Color(0xFF38202A),
      onErrorContainer: Color(0xFFFFE8E2),

      // Surface colors
      surface: Color(0xFF121212),
      onSurface: Color(0xFFE1E1E1),

      // Surface Variant
      surfaceContainer: Color(0xFF2A2A2A),
      surfaceContainerHighest: Color(0xFF2A2A2A),
      onSurfaceVariant: Color(0xFFB8C4D4),
      outline: Color(0xFF6B7A8A),
      outlineVariant: Color(0xFF3A4452),

      // Scrim
      scrim: Colors.black,

      // Brightness
      brightness: Brightness.dark,

      // Shadow
      shadow: Colors.black,

      // Inversions
      inversePrimary: Color(0xFF78CCEE),
      inverseSurface: Color(0xFF2A2B3D),
      onInverseSurface: Color(0xFF2A2B3D),
    );
  }

  // Create AppBar theme
  static AppBarTheme _getAppBarTheme(ColorScheme colorScheme) {
    return AppBarTheme(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      centerTitle: true,
      elevation: 0,
    );
  }

  // Create Card theme
  static CardThemeData _getCardTheme() {
    return const CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.symmetric(vertical: 8),
    );
  }

  // Create ElevatedButton theme
  static ElevatedButtonThemeData _getElevatedButtonTheme(
    ColorScheme colorScheme,
  ) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        elevation: 3,
      ),
    );
  }

  // Create OutlinedButton theme
  static OutlinedButtonThemeData _getOutlinedButtonTheme(
    ColorScheme colorScheme,
  ) {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colorScheme.primary,
        side: BorderSide(color: colorScheme.outline),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      ),
    );
  }

  // Create TextButton theme
  static TextButtonThemeData _getTextButtonTheme(ColorScheme colorScheme) {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: colorScheme.primary,
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  // Create InputDecoration theme
  static InputDecorationTheme _getInputDecorationTheme(
    ColorScheme colorScheme,
  ) {
    return InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surfaceContainer,
      contentPadding: const EdgeInsets.all(16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colorScheme.outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colorScheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colorScheme.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colorScheme.error),
      ),
    );
  }

  static NavigationBarThemeData _getNavigationBarTheme(
    ColorScheme colorScheme,
  ) {
    return NavigationBarThemeData(
      elevation: 4,
      shadowColor: colorScheme.onSurface,
      backgroundColor: colorScheme.surface,
      indicatorColor: Colors.transparent,
      iconTheme: WidgetStateProperty.fromMap({
        WidgetState.selected: IconThemeData(
          color: colorScheme.primary,
          size: 28,
        ),
        WidgetState.any: IconThemeData(
          color: colorScheme.onSurface.withValues(alpha: 0.8),
          size: 28,
        ),
      }),
      labelTextStyle: WidgetStateProperty.fromMap({
        WidgetState.selected: TextStyle(color: colorScheme.primary),
        WidgetState.any: TextStyle(
          color: colorScheme.onSurface.withValues(alpha: 0.8),
        ),
      }),
    );
  }

  static FloatingActionButtonThemeData _getFloatingActionButtonTheme(
    ColorScheme colorScheme,
  ) {
    return FloatingActionButtonThemeData(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
    );
  }

  static ChipThemeData _getChipTheme(ColorScheme colorScheme) {
    return ChipThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: colorScheme.surfaceContainer,
      labelStyle: TextStyle(color: colorScheme.onSurface),
      side: BorderSide.none,
    );
  }

  static TextTheme _getTextTheme() {
    return const TextTheme(
      bodyLarge: TextStyle(fontSize: 16, fontVariations: [weight400]),
      bodyMedium: TextStyle(fontSize: 14, fontVariations: [weight400]),
      bodySmall: TextStyle(fontSize: 12, fontVariations: [weight400]),
      titleLarge: TextStyle(fontSize: 24, fontVariations: [weight400]),
      titleMedium: TextStyle(fontSize: 20, fontVariations: [weight400]),
      titleSmall: TextStyle(fontSize: 16, fontVariations: [weight400]),
      headlineLarge: TextStyle(fontSize: 32, fontVariations: [weight300]),
      headlineMedium: TextStyle(fontSize: 28, fontVariations: [weight300]),
      headlineSmall: TextStyle(fontSize: 24, fontVariations: [weight300]),
      labelLarge: TextStyle(fontSize: 16, fontVariations: [weight700]),
      labelMedium: TextStyle(fontSize: 14, fontVariations: [weight600]),
      labelSmall: TextStyle(fontSize: 12, fontVariations: [weight600]),
      displayLarge: TextStyle(fontSize: 40, fontVariations: [weight700]),
      displayMedium: TextStyle(fontSize: 32, fontVariations: [weight500]),
      displaySmall: TextStyle(fontSize: 24, fontVariations: [weight600]),
    );
  }

  static SnackBarThemeData _getSnackBarTheme(ColorScheme colorScheme) {
    return SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      showCloseIcon: true,
      contentTextStyle: TextStyle(color: colorScheme.onSurface),
      actionTextColor: colorScheme.primary,
      closeIconColor: colorScheme.onSurface,
      backgroundColor: colorScheme.surfaceContainer,
    );
  }

  // Helper method to create linear gradients
  static LinearGradient _createGradient(Color startColor, Color endColor) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [startColor, endColor],
    );
  }

  static InputDecoration defaultInputDecoration(
    BuildContext context, {
    required String labelText,
    bool enabled = true,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool? alignLabelWithHint,
  }) {
    final colorScheme = context.colorScheme;
    return InputDecoration(
      filled: true,
      labelText: labelText,
      prefixIcon: prefixIcon,
      prefixIconColor: enabled ? colorScheme.onSurface : colorScheme.outline,
      suffixIcon: suffixIcon,
      suffixIconColor: enabled ? colorScheme.onSurface : colorScheme.outline,
      alignLabelWithHint: alignLabelWithHint,
      fillColor: colorScheme.surfaceContainer,
      contentPadding: const EdgeInsets.all(16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colorScheme.outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colorScheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colorScheme.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colorScheme.error),
      ),
    );
  }
}

/// Custom ThemeExtension for gradients
class AppGradients extends ThemeExtension<AppGradients> {
  AppGradients({
    required this.primary,
    required this.secondary,
    required this.tertiary,
  });
  final LinearGradient primary;
  final LinearGradient secondary;
  final LinearGradient tertiary;

  @override
  ThemeExtension<AppGradients> copyWith({
    LinearGradient? primary,
    LinearGradient? secondary,
    LinearGradient? tertiary,
  }) {
    return AppGradients(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      tertiary: tertiary ?? this.tertiary,
    );
  }

  @override
  ThemeExtension<AppGradients> lerp(
    covariant ThemeExtension<AppGradients>? other,
    double t,
  ) {
    if (other is! AppGradients) {
      return this;
    }

    return AppGradients(
      primary: LinearGradient.lerp(primary, other.primary, t)!,
      secondary: LinearGradient.lerp(secondary, other.secondary, t)!,
      tertiary: LinearGradient.lerp(tertiary, other.tertiary, t)!,
    );
  }
}
