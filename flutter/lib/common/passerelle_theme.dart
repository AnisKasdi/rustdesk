import 'package:flutter/material.dart';

class PasserelleTheme {
  PasserelleTheme._();

  static const ink = Color(0xFFFFF3E4);
  static const muted = Color(0xFFD9C7DC);
  static const background = Color(0xFF15111F);
  static const panel = Color(0xFF20192D);
  static const line = Color(0xFF554366);
  static const gold = Color(0xFFFFCF80);
  static const lilac = Color(0xFFDAC1FF);
  static const rose = Color(0xFF9D5274);
  static const shadow = Color(0xFF0D0A13);

  static ThemeData apply(ThemeData base) {
    final dark = base.brightness == Brightness.dark;
    final canvas = dark ? background : const Color(0xFFFAF4F8);
    final surface = dark ? panel : const Color(0xFFF2E8F4);
    final text = dark ? ink : background;
    final secondary = dark ? muted : const Color(0xFF635068);
    final accent = dark ? gold : const Color(0xFF6E3C58);
    final foreground = dark ? background : Colors.white;
    final edge = dark ? line : const Color(0xFFBFA9C6);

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
        secondary: dark ? lilac : const Color(0xFF624579),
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
