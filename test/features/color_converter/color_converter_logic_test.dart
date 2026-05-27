import 'package:devkit_flutter/features/color_converter/color_converter_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ColorConverterLogic', () {
    test('parses six-digit hex', () {
      final result = ColorConverterLogic.parseHex('#2563EB');

      expect(result.hex, '#2563EB');
      expect(result.rgb, 'rgb(37, 99, 235)');
    });

    test('parses three-digit hex', () {
      final result = ColorConverterLogic.parseHex('fff');

      expect(result.hex, '#FFFFFF');
      expect(result.rgb, 'rgb(255, 255, 255)');
      expect(result.hsl, 'hsl(0, 0%, 100%)');
    });

    test('throws for invalid hex', () {
      expect(
        () => ColorConverterLogic.parseHex('#12xz'),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
