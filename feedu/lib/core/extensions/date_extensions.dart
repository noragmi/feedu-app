extension DateExtensions on DateTime {
  /// Returns the date portion in `YYYY-MM-DD` (UTC).
  String toDateOnlyStringUtc() => toUtc().toIso8601String().split('T').first;
}
