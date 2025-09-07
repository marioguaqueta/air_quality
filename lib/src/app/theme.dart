import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';

({ThemeData light, ThemeData dark}) buildAppTheme() {
  final scheme = FlexSchemeColor.from(primary: const Color(0xFF001D6C));
  final light = FlexThemeData.light(
    colors: scheme,
    useMaterial3: true,
    scaffoldBackground: const Color(0xFFF6F7F9),
  );
  final dark = FlexThemeData.dark(
    colors: scheme,
    useMaterial3: true,
  );
  return (light: light, dark: dark);
}
