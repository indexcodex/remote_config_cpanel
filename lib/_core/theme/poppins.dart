import 'package:flutter/material.dart';

class ThemePoppins {
  final String _fontName = 'poppins';

  ThemeData get lightMode {
    return ThemeData.light().copyWith(
      textTheme: TextTheme(
        bodyMedium: TextStyle(color: Colors.black87, fontFamily: _fontName),
      ),
    );
  }

  ThemeData get darkMode {
    return ThemeData.dark().copyWith(
      textTheme: TextTheme(
        bodyMedium: TextStyle(color: Colors.white, fontFamily: _fontName),
      ),
    );
  }

  TextStyle get light {
    return TextStyle(fontFamily: _fontName, fontWeight: FontWeight.w300);
  }

  TextStyle get regular {
    return TextStyle(fontFamily: _fontName, fontWeight: FontWeight.w400);
  }

  TextStyle get medium {
    return TextStyle(fontFamily: _fontName, fontWeight: FontWeight.w500);
  }

  TextStyle get semibold {
    return TextStyle(fontFamily: _fontName, fontWeight: FontWeight.w600);
  }

  TextStyle get bold {
    return TextStyle(fontFamily: _fontName, fontWeight: FontWeight.w700);
  }
}
