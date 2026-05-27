class UrlCodecLogic {
  const UrlCodecLogic._();

  static String encodeText(String input) {
    return Uri.encodeComponent(input);
  }

  static String decodeText(String input) {
    try {
      return Uri.decodeComponent(input);
    } on ArgumentError catch (error) {
      throw FormatException(error.message.toString());
    }
  }
}
