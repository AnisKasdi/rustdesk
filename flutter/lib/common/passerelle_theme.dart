import 'package:flutter/material.dart';

class PasserelleTheme {
  PasserelleTheme._();

  static const ink = Color(0xFFFFF3E4);
  static const muted = Color(0xFFD5E4EC);
  static const background = Color(0xFF131E2D);
  static const panel = Color(0xFF1D3045);
  static const line = Color(0xFF576D82);
  static const gold = Color(0xFFFFCF80);
  static const sea = Color(0xFFBCE4FC);
  static const red = Color(0xFF9D4635);
  static const shadow = Color(0xFF0B121E);

  static ThemeData apply(ThemeData base) {
    final dark = base.brightness == Brightness.dark;
    final canvas = dark ? background : const Color(0xFFFFF7E6);
    final surface = dark ? panel : const Color(0xFFF5E7CD);
    final text = dark ? ink : background;
    final secondary = dark ? muted : const Color(0xFF514B40);
    final accent = dark ? gold : const Color(0xFF963928);
    final foreground = dark ? background : Colors.white;
    final edge = dark ? line : const Color(0xFFC0AA84);

    return base.copyWith(
      scaffoldBackgroundColor: canvas,
      canvasColor: canvas,
      cardColor: surface,
      dialogBackgroundColor: surface,
      dividerColor: edge,
      hintColor: secondary,
      colorScheme: base.colorScheme.copyWith(
        primary: accent,
        onPrimary: foreground,
        secondary: dark ? sea : const Color(0xFF2F627C),
        onSecondary: foreground,
        surface: surface,
        onSurface: text,
        background: canvas,
        onBackground: text,
        outline: edge,
      ),
      appBarTheme: base.appBarTheme.copyWith(
        backgroundColor: canvas,
        foregroundColor: text,
        elevation: 0,
      ),
      bottomNavigationBarTheme: base.bottomNavigationBarTheme.copyWith(
        backgroundColor: surface,
        selectedItemColor: accent,
        unselectedItemColor: secondary,
      ),
      inputDecorationTheme: base.inputDecorationTheme.copyWith(
        fillColor: surface,
        focusedBorder:
            OutlineInputBorder(borderSide: BorderSide(color: accent)),
      ),
      popupMenuTheme: base.popupMenuTheme.copyWith(color: surface),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: foreground,
          shape: const RoundedRectangleBorder(),
        ),
      ),
    );
  }
}
