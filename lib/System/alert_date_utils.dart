DateTime? parseAlertDate(Map<String, dynamic> alert) {
  final timestamp = alert['timestamp'];
  final parsedTimestamp = _parseDateValue(timestamp);
  if (parsedTimestamp != null) return parsedTimestamp;

  return _parseDateValue(alert['created_at']);
}

String? formatAlertDateTime(Object? value) {
  final date = _parseDateValue(value);
  if (date == null) return null;

  final year = date.year.toString().padLeft(4, '0');
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  final hour = date.hour.toString().padLeft(2, '0');
  final minute = date.minute.toString().padLeft(2, '0');
  final second = date.second.toString().padLeft(2, '0');
  return '$year-$month-$day\n$hour:$minute:$second';
}

DateTime? _parseDateValue(Object? value) {
  if (value is num) return _dateFromEpoch(value);
  if (value is! String) return null;

  final trimmed = value.trim();
  if (trimmed.isEmpty) return null;

  final numeric = num.tryParse(trimmed);
  if (numeric != null) return _dateFromEpoch(numeric);

  final dayFirst = RegExp(
    r'^(\d{1,2})/(\d{1,2})/(\d{4})(?:[, T]+(\d{1,2}):(\d{2})(?::(\d{2}))?)?$',
  ).firstMatch(trimmed);
  if (dayFirst != null) {
    final day = int.parse(dayFirst.group(1)!);
    final month = int.parse(dayFirst.group(2)!);
    final year = int.parse(dayFirst.group(3)!);
    return _validatedDate(
      year,
      month,
      day,
      int.tryParse(dayFirst.group(4) ?? '0') ?? 0,
      int.tryParse(dayFirst.group(5) ?? '0') ?? 0,
      int.tryParse(dayFirst.group(6) ?? '0') ?? 0,
    );
  }

  final snort = RegExp(
    r'^(\d{1,2})/(\d{1,2})-(\d{1,2}):(\d{2}):(\d{2})$',
  ).firstMatch(trimmed);
  if (snort != null) {
    return _validatedDate(
      DateTime.now().year,
      int.parse(snort.group(1)!),
      int.parse(snort.group(2)!),
      int.parse(snort.group(3)!),
      int.parse(snort.group(4)!),
      int.parse(snort.group(5)!),
    );
  }

  return DateTime.tryParse(trimmed)?.toLocal();
}

DateTime? _dateFromEpoch(num value) {
  if (!value.isFinite) return null;
  final milliseconds = value.abs() < 100000000000 ? value * 1000 : value;
  if (!milliseconds.isFinite ||
      milliseconds < -8640000000000000 ||
      milliseconds > 8640000000000000) {
    return null;
  }
  return DateTime.fromMillisecondsSinceEpoch(milliseconds.round());
}

DateTime? _validatedDate(
  int year,
  int month,
  int day,
  int hour,
  int minute,
  int second,
) {
  if (hour > 23 || minute > 59 || second > 59) return null;
  final date = DateTime(year, month, day, hour, minute, second);
  if (date.year != year ||
      date.month != month ||
      date.day != day ||
      date.hour != hour ||
      date.minute != minute ||
      date.second != second) {
    return null;
  }
  return date;
}
