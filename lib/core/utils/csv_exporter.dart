/// Encoder CSV (RFC 4180) murni Dart untuk dijalankan di background isolate.
String encodeCsvRows(List<List<String>> rows) {
  final buffer = StringBuffer();
  for (final row in rows) {
    for (var i = 0; i < row.length; i++) {
      if (i > 0) buffer.write(',');
      buffer.write(_escapeCell(row[i]));
    }
    buffer.write('\r\n');
  }
  return buffer.toString();
}

String _escapeCell(String value) {
  final needsQuote =
      value.contains(',') ||
      value.contains('"') ||
      value.contains('\n') ||
      value.contains('\r');
  if (!needsQuote) return value;
  return '"${value.replaceAll('"', '""')}"';
}
