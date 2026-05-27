import 'dart:convert';

class Base64CodecLogic {
  const Base64CodecLogic._();

  static String encodeText(String input) {
    return base64Encode(utf8.encode(input));
  }

  static String decodeText(String input) {
    final normalized = input.trim();
    final bytes = base64Decode(normalized);
    return utf8.decode(bytes);
  }
}
