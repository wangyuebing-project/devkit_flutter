import 'package:devkit_flutter/features/json_formatter/json_formatter_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('JsonFormatterLogic', () {
    test('formats object json', () {
      final output = JsonFormatterLogic.format(
        '{"name":"DevKit","enabled":true}',
      );

      expect(output, contains('{\n'));
      expect(output, contains('  "name": "DevKit"'));
      expect(output, contains('  "enabled": true'));
    });

    test('formats array json', () {
      final output = JsonFormatterLogic.format('[{"id":1},{"id":2}]');

      expect(output, contains('[\n'));
      expect(output, contains('    "id": 1'));
    });

    test('compacts json', () {
      final output = JsonFormatterLogic.compact('{\n  "name": "DevKit"\n}');

      expect(output, '{"name":"DevKit"}');
    });

    test('throws format exception for invalid json', () {
      expect(
        () => JsonFormatterLogic.format('{"name":}'),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
