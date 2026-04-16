/// Validates and sanitizes JSON backup payloads before import.
class JsonSanitizer {
  static const _requiredKeys = [
    'version',
    'exportedAt',
    'users',
    'students',
    'psychologicalTests',
    'counselingSessions',
    'cumulativeRecords',
    'academicRecords',
  ];

  static Map<String, dynamic>? validateBackup(Map<String, dynamic> json) {
    for (final key in _requiredKeys) {
      if (!json.containsKey(key)) return null;
    }
    if (json['version'] != '1.0') return null;
    return json;
  }

  static String sanitizeString(dynamic value) {
    if (value == null) return '';
    return value.toString().trim();
  }

  static DateTime? sanitizeDateTime(dynamic value) {
    if (value == null) return null;
    try {
      return DateTime.parse(value.toString());
    } catch (_) {
      return null;
    }
  }

  static bool sanitizeBool(dynamic value) {
    if (value == null) return false;
    if (value is bool) return value;
    return value.toString().toLowerCase() == 'true';
  }

  static double? sanitizeDouble(dynamic value) {
    if (value == null) return null;
    return double.tryParse(value.toString());
  }

  static int? sanitizeInt(dynamic value) {
    if (value == null) return null;
    return int.tryParse(value.toString());
  }
}
