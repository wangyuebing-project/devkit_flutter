import 'package:devkit_flutter/features/base64_codec/base64_codec_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Base64CodecLogic', () {
    test('encodes and decodes English text', () {
      final encoded = Base64CodecLogic.encodeText('hello');

      expect(encoded, 'aGVsbG8=');
      expect(Base64CodecLogic.decodeText(encoded), 'hello');
    });

    test('encodes and decodes Chinese text', () {
      final encoded = Base64CodecLogic.encodeText('你好 DevKit');

      expect(Base64CodecLogic.decodeText(encoded), '你好 DevKit');
    });

    test('throws for invalid base64', () {
      expect(
        () => Base64CodecLogic.decodeText('%%%'),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
