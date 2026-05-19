extension DateExtensions on DateTime {
  /// Returns the date portion in `YYYY-MM-DD` (UTC).
  String toDateOnlyStringUtc() => toUtc().toIso8601String().split('T').first;
}

extension DateExtension on DateTime? {
  int daysFromNowAbs() {
    final dt = this;
    if (dt == null) {
      return 0;
    }
    return dt.difference(DateTime.now()).inDays.abs();
  }
}
