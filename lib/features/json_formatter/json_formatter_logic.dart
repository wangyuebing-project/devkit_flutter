import 'dart:convert';

class JsonFormatterLogic {
  const JsonFormatterLogic._();

  static String format(String input) {
    final value = _decode(input);
    return const JsonEncoder.withIndent('  ').convert(value);
  }

  static String compact(String input) {
    final value = _decode(input);
    return jsonEncode(value);
  }

  static Object? _decode(String input) {
    return jsonDecode(input);
  }
}
