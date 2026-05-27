class ColorConverterLogic {
  const ColorConverterLogic._();

  static ColorConversion parseHex(String input) {
    final normalized = _normalizeHex(input);
    final red = int.parse(normalized.substring(0, 2), radix: 16);
    final green = int.parse(normalized.substring(2, 4), radix: 16);
    final blue = int.parse(normalized.substring(4, 6), radix: 16);
    return ColorConversion(red: red, green: green, blue: blue);
  }

  static String _normalizeHex(String input) {
    var value = input.trim();
    if (value.startsWith('#')) {
      value = value.substring(1);
    }

    if (value.length == 3) {
      value = value.split('').map((char) => '$char$char').join();
    }

    final isValid = RegExp(r'^[0-9a-fA-F]{6}$').hasMatch(value);
    if (!isValid) {
      throw const FormatException('请输入 3 位或 6 位 HEX 颜色值。');
    }

    return value.toUpperCase();
  }
}

class ColorConversion {
  const ColorConversion({
    required this.red,
    required this.green,
    required this.blue,
  });

  final int red;
  final int green;
  final int blue;

  String get hex {
    final r = red.toRadixString(16).padLeft(2, '0').toUpperCase();
    final g = green.toRadixString(16).padLeft(2, '0').toUpperCase();
    final b = blue.toRadixString(16).padLeft(2, '0').toUpperCase();
    return '#$r$g$b';
  }

  String get rgb => 'rgb($red, $green, $blue)';

  String get hsl {
    final r = red / 255;
    final g = green / 255;
    final b = blue / 255;
    final max = [r, g, b].reduce((a, value) => a > value ? a : value);
    final min = [r, g, b].reduce((a, value) => a < value ? a : value);
    final lightness = (max + min) / 2;

    if (max == min) {
      return 'hsl(0, 0%, ${(lightness * 100).round()}%)';
    }

    final delta = max - min;
    final saturation = lightness > 0.5
        ? delta / (2 - max - min)
        : delta / (max + min);

    double hue;
    if (max == r) {
      hue = (g - b) / delta + (g < b ? 6 : 0);
    } else if (max == g) {
      hue = (b - r) / delta + 2;
    } else {
      hue = (r - g) / delta + 4;
    }
    hue /= 6;

    return 'hsl(${(hue * 360).round()}, ${(saturation * 100).round()}%, ${(lightness * 100).round()}%)';
  }

  int get argbValue {
    return 0xFF000000 | (red << 16) | (green << 8) | blue;
  }

  String toDisplayText() {
    return ['HEX: $hex', 'RGB: $rgb', 'HSL: $hsl'].join('\n');
  }
}
