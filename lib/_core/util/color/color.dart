import 'dart:ui';

class DartClientColor {
  /// converts an RGB string to Color
  ///
  /// Usage:
  /// - parseColor('#RRGGBB')
  /// - parseColor('#AARRGGBB')
  Color? parseColor(String? hex) {
    if (hex == null) return null;

    var value = hex.replaceFirst('#', '');

    // If no alpha is provided, assume FF.
    if (value.length == 6) {
      value = 'FF$value';
    }

    return Color(int.parse(value, radix: 16));
  }
}
