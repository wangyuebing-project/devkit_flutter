import 'package:devkit_flutter/features/timestamp_converter/timestamp_converter_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TimestampConverterLogic', () {
    test('parses unix seconds', () {
      final result = TimestampConverterLogic.parse('1700000000');

      expect(result.unixSeconds, 1700000000);
      expect(result.unixMilliseconds, 1700000000000);
    });

    test('parses unix milliseconds', () {
      final result = TimestampConverterLogic.parse('1700000000000');

      expect(result.unixSeconds, 1700000000);
      expect(result.unixMilliseconds, 1700000000000);
    });

    test('parses date string', () {
      final result = TimestampConverterLogic.parse('2024-01-01T00:00:00Z');

      expect(result.unixMilliseconds, 1704067200000);
    });

    test('throws for invalid input', () {
      expect(
        () => TimestampConverterLogic.parse('not-a-date'),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
