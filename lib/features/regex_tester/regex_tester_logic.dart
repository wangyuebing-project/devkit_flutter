class RegexTesterLogic {
  const RegexTesterLogic._();

  static RegexTestResult test({
    required String pattern,
    required String text,
    bool caseSensitive = true,
    bool multiLine = false,
    bool dotAll = false,
  }) {
    if (pattern.trim().isEmpty) {
      throw const FormatException('请输入正则表达式。');
    }

    final regex = RegExp(
      pattern,
      caseSensitive: caseSensitive,
      multiLine: multiLine,
      dotAll: dotAll,
    );
    final matches = regex
        .allMatches(text)
        .map(RegexMatchInfo.fromMatch)
        .toList();
    return RegexTestResult(pattern: pattern, matches: matches);
  }
}

class RegexTestResult {
  const RegexTestResult({required this.pattern, required this.matches});

  final String pattern;
  final List<RegexMatchInfo> matches;

  String toDisplayText() {
    if (matches.isEmpty) {
      return '匹配数量: 0\n未找到匹配项。';
    }

    final lines = ['匹配数量: ${matches.length}', ''];
    for (var index = 0; index < matches.length; index += 1) {
      final match = matches[index];
      lines.add('${index + 1}. ${match.text}  [${match.start}, ${match.end})');
    }
    return lines.join('\n');
  }
}

class RegexMatchInfo {
  const RegexMatchInfo({
    required this.text,
    required this.start,
    required this.end,
  });

  factory RegexMatchInfo.fromMatch(RegExpMatch match) {
    return RegexMatchInfo(
      text: match.group(0) ?? '',
      start: match.start,
      end: match.end,
    );
  }

  final String text;
  final int start;
  final int end;
}
