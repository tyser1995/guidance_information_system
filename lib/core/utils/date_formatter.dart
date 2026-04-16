import 'package:intl/intl.dart';

class DateFormatter {
  static final DateFormat _date = DateFormat('MMM dd, yyyy');
  static final DateFormat _dateTime = DateFormat('MMM dd, yyyy hh:mm a');
  static final DateFormat _iso = DateFormat("yyyy-MM-dd'T'HH:mm:ss");
  static final DateFormat _fileStamp = DateFormat('yyyyMMdd_HHmmss');
  static final DateFormat _schoolYear = DateFormat('yyyy');

  static String formatDate(DateTime? dt) =>
      dt == null ? '—' : _date.format(dt);

  static String formatDateTime(DateTime? dt) =>
      dt == null ? '—' : _dateTime.format(dt);

  static String toIso(DateTime dt) => _iso.format(dt);

  static String toFileStamp(DateTime dt) => _fileStamp.format(dt);

  static String schoolYear(DateTime dt) {
    final year = dt.year;
    final month = dt.month;
    return month >= 6 ? '$year-${year + 1}' : '${year - 1}-$year';
  }

  static DateTime? tryParse(String? value) {
    if (value == null) return null;
    try {
      return DateTime.parse(value);
    } catch (_) {
      return null;
    }
  }
}
