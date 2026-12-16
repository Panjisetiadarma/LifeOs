/// Utilitas format tanggal, waktu, dan mata uang default Indonesia (pure Dart).
///
/// Format bawaan sesuai PRD/SRS:
/// - Bahasa: Indonesia
/// - Tanggal: `dd/MM/yyyy`
/// - Awal minggu: Senin (1 = Senin .. 7 = Minggu)
/// - Mata uang: `IDR`
abstract final class AppDateUtils {
  static const List<String> _dayNames = [
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
    'Sabtu',
    'Minggu',
  ];

  static const List<String> _dayShortNames = [
    'Sen',
    'Sel',
    'Rab',
    'Kam',
    'Jum',
    'Sab',
    'Min',
  ];

  static const List<String> _monthNames = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  static const List<String> _monthShortNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  static String twoDigits(int n) => n.toString().padLeft(2, '0');

  /// `dd/MM/yyyy`
  static String formatDate(DateTime date) =>
      '${twoDigits(date.day)}/${twoDigits(date.month)}/${date.year}';

  /// `HH:mm`
  static String formatTime(DateTime date) =>
      '${twoDigits(date.hour)}:${twoDigits(date.minute)}';

  /// `dd/MM/yyyy HH:mm`
  static String formatDateTime(DateTime date) =>
      '${formatDate(date)} ${formatTime(date)}';

  /// `Senin, 16 Desember 2026`
  static String formatFullDate(DateTime date) =>
      '${dayName(date.weekday)}, ${date.day} ${monthName(date.month)} ${date.year}';

  /// `16 Des 2026`
  static String formatShortDate(DateTime date) =>
      '${date.day} ${_monthShortNames[date.month - 1]} ${date.year}';

  /// `Desember 2026`
  static String formatMonthYear(DateTime date) =>
      '${monthName(date.month)} ${date.year}';

  /// `YYYY-MM-DD` (untuk nama berkas ekspor & pengelompokan harian)
  static String formatIsoDate(DateTime date) =>
      '${date.year}-${twoDigits(date.month)}-${twoDigits(date.day)}';

  static String dayName(int weekday) => _dayNames[(weekday - 1).clamp(0, 6)];

  static String dayShortName(int weekday) =>
      _dayShortNames[(weekday - 1).clamp(0, 6)];

  static String monthName(int month) => _monthNames[(month - 1).clamp(0, 11)];

  static DateTime dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  /// Mengembalikan hari Senin pada minggu yang memuat [date].
  static DateTime startOfWeekMonday(DateTime date) {
    final normalized = dateOnly(date);
    return normalized.subtract(Duration(days: normalized.weekday - 1));
  }

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Mengubah total menit menjadi ringkasan durasi, mis. `1 jam 30 mnt`.
  static String formatDurationMinutes(int totalMinutes) {
    if (totalMinutes <= 0) return '0 mnt';
    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;
    if (hours == 0) return '$minutes mnt';
    if (minutes == 0) return '$hours jam';
    return '$hours jam $minutes mnt';
  }

  /// Format angka dengan pemisah ribuan titik ala Indonesia.
  static String formatNumber(num value, {int? decimals}) {
    final isNegative = value < 0;
    final absVal = value.abs();
    final String fixed;
    if (decimals != null) {
      fixed = absVal.toStringAsFixed(decimals);
    } else if (absVal == absVal.roundToDouble()) {
      fixed = absVal.round().toString();
    } else {
      fixed = absVal.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
    }
    final parts = fixed.split('.');
    final intPart = parts[0];
    final buffer = StringBuffer();
    for (var i = 0; i < intPart.length; i++) {
      final posFromEnd = intPart.length - i;
      if (i > 0 && posFromEnd % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(intPart[i]);
    }
    if (parts.length > 1) {
      buffer
        ..write(',')
        ..write(parts[1]);
    }
    return '${isNegative ? '-' : ''}$buffer';
  }

  /// Format mata uang Rupiah (default `Rp 10.000`).
  static String formatCurrency(num value, {String currency = 'IDR'}) {
    final formatted = formatNumber(value, decimals: 0);
    if (currency == 'IDR') return 'Rp $formatted';
    return '$currency $formatted';
  }

  /// Parse string `HH:mm` menjadi `(hour, minute)`. Mengembalikan null jika tidak valid.
  static ({int hour, int minute})? parseHourMinute(String? raw) {
    if (raw == null) return null;
    final parts = raw.trim().split(':');
    if (parts.length != 2) return null;
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) return null;
    if (hour < 0 || hour > 23 || minute < 0 || minute > 59) return null;
    return (hour: hour, minute: minute);
  }
}
