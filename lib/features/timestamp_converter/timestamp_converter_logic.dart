class TimestampConverterLogic {
  const TimestampConverterLogic._();

  static TimestampConversion parse(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) {
      throw const FormatException('请输入时间戳或日期时间。');
    }

    final number = int.tryParse(trimmed);
    if (number != null) {
      final milliseconds = trimmed.length >= 13 ? number : number * 1000;
      return TimestampConversion.fromDateTime(
        DateTime.fromMillisecondsSinceEpoch(milliseconds),
      );
    }

    final dateTime = DateTime.tryParse(trimmed);
    if (dateTime == null) {
      throw const FormatException('无法识别日期时间格式。');
    }

    return TimestampConversion.fromDateTime(dateTime.toLocal());
  }

  static TimestampConversion current() {
    return TimestampConversion.fromDateTime(DateTime.now());
  }
}

class TimestampConversion {
  const TimestampConversion({
    required this.localDateTime,
    required this.unixSeconds,
    required this.unixMilliseconds,
  });

  factory TimestampConversion.fromDateTime(DateTime dateTime) {
    final local = dateTime.toLocal();
    final milliseconds = local.millisecondsSinceEpoch;
    return TimestampConversion(
      localDateTime: local,
      unixSeconds: milliseconds ~/ 1000,
      unixMilliseconds: milliseconds,
    );
  }

  final DateTime localDateTime;
  final int unixSeconds;
  final int unixMilliseconds;

  String toDisplayText() {
    return [
      '本地时间: ${_formatDateTime(localDateTime)}',
      'Unix 秒: $unixSeconds',
      'Unix 毫秒: $unixMilliseconds',
      'UTC 时间: ${localDateTime.toUtc().toIso8601String()}',
    ].join('\n');
  }

  static String _formatDateTime(DateTime value) {
    final year = value.year.toString().padLeft(4, '0');
    final month = value.month.toString().padLeft(2, '0');
    final day = value.day.toString().padLeft(2, '0');
    final hour = value.hour.toString().padLeft(2, '0');
    final minute = value.minute.toString().padLeft(2, '0');
    final second = value.second.toString().padLeft(2, '0');
    return '$year-$month-$day $hour:$minute:$second';
  }
}
