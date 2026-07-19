import 'package:flutter/material.dart';

/// Application theming.
///
/// Material Design 3 with light and dark variants. Dark mode support is a
/// non-functional requirement (see requirements §6 Usability).
class AppTheme {
  AppTheme._();

  static const Color _seed = Color(0xFF3D5AFE);

  static ThemeData get light => _base(Brightness.light);
  static ThemeData get dark => _base(Brightness.dark);

  static ThemeData _base(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      appBarTheme: const AppBarTheme(centerTitle: false),
      cardTheme: CardThemeData(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
