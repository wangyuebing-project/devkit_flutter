import 'package:devkit_flutter/features/regex_tester/regex_tester_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('RegexTesterLogic', () {
    test('finds multiple matches', () {
      final result = RegexTesterLogic.test(
        pattern: r'\d+',
        text: 'a1 b22 c333',
      );

      expect(result.matches, hasLength(3));
      expect(result.matches[1].text, '22');
    });

    test('supports case insensitive matching', () {
      final result = RegexTesterLogic.test(
        pattern: 'devkit',
        text: 'DevKit',
        caseSensitive: false,
      );

      expect(result.matches, hasLength(1));
    });

    test('throws for empty pattern', () {
      expect(
        () => RegexTesterLogic.test(pattern: '', text: 'abc'),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
