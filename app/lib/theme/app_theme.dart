import 'package:flutter/material.dart';

/// Every colour, radius and spacing value the app uses lives here.
class AppTheme {
  const AppTheme._();

  static const Color seed = Color(0xFF6C5CE7);
  static const Color accent = Color(0xFF2ED3B7);
  static const double radius = 20;
  static const double gap = 16;

  /// Flat tint of an accent colour over the card surface. No gradients.
  static Color tonal(BuildContext context, Color base, {double strength = 1}) {
    final ThemeData t = Theme.of(context);
    final bool isDark = t.brightness == Brightness.dark;
    final Color card = t.cardTheme.color ?? t.colorScheme.surface;
    return Color.alphaBlend(
      base.withOpacity((isDark ? 0.16 : 0.10) * strength),
      card,
    );
  }

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
    );
    final Color page = isDark ? const Color(0xFF0D0F14) : const Color(0xFFF4F5FA);
    final Color surface = isDark ? const Color(0xFF171A22) : Colors.white;
    final Color line = isDark ? const Color(0xFF252A36) : const Color(0xFFE3E6EF);

    final TextTheme text = ThemeData(brightness: brightness).textTheme
        .apply(fontFamily: 'Cairo')
        .copyWith(
          displaySmall: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w700,
            fontSize: 30,
            height: 1.25,
            color: scheme.onSurface,
          ),
          titleLarge: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w700,
            fontSize: 20,
            height: 1.4,
            color: scheme.onSurface,
          ),
          titleMedium: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w600,
            fontSize: 16,
            height: 1.4,
            color: scheme.onSurface,
          ),
          bodyMedium: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 14,
            height: 1.7,
            color: isDark ? const Color(0xFFB9C0CE) : const Color(0xFF4A5162),
          ),
          labelLarge: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: scheme.onSurface,
          ),
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme.copyWith(surface: surface),
      fontFamily: 'Cairo',
      textTheme: text,
      scaffoldBackgroundColor: page,
      appBarTheme: AppBarTheme(
        backgroundColor: page,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: text.titleLarge,
        iconTheme: IconThemeData(color: scheme.onSurface),
      ),
      cardTheme: CardTheme(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
      dividerTheme: DividerThemeData(color: line, thickness: 1, space: 1),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          textStyle: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          side: BorderSide(color: line),
          textStyle: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? const Color(0xFF1D212B) : const Color(0xFFF0F1F7),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: text.bodyMedium,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.primary, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.error, width: 1.2),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: scheme.primary.withOpacity(0.16),
        height: 68,
        labelTextStyle: const WidgetStatePropertyAll<TextStyle>(
          TextStyle(fontFamily: 'Cairo', fontSize: 11.5),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF232833),
        contentTextStyle: const TextStyle(fontFamily: 'Cairo', color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.primary.withOpacity(0.14),
        circularTrackColor: scheme.primary.withOpacity(0.14),
      ),
    );
  }
}
