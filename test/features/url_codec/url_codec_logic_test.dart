import 'package:devkit_flutter/features/url_codec/url_codec_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('UrlCodecLogic', () {
    test('encodes and decodes url text', () {
      final encoded = UrlCodecLogic.encodeText('name=张三&tool=DevKit Flutter');

      expect(encoded, contains('%E5%BC%A0%E4%B8%89'));
      expect(UrlCodecLogic.decodeText(encoded), 'name=张三&tool=DevKit Flutter');
    });

    test('throws for malformed percent encoding', () {
      expect(
        () => UrlCodecLogic.decodeText('%E4%ZZ'),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
