import '../../../core/utils/id_generator.dart';

/// Kategori jadwal (SRS 5.1 / FR-SCH-01).
enum ScheduleCategory {
  kuliah('kuliah', 'Kuliah'),
  tugas('tugas', 'Tugas'),
  ujian('ujian', 'Ujian'),
  olahraga('olahraga', 'Olahraga'),
  kerja('kerja', 'Kerja'),
  pribadi('pribadi', 'Pribadi');

  const ScheduleCategory(this.code, this.label);
  final String code;
  final String label;

  static ScheduleCategory fromCode(String raw) => ScheduleCategory.values
      .firstWhere((e) => e.code == raw, orElse: () => ScheduleCategory.pribadi);
}

enum SchedulePriority {
  rendah('rendah', 'Rendah'),
  sedang('sedang', 'Sedang'),
  tinggi('tinggi', 'Tinggi');

  const SchedulePriority(this.code, this.label);
  final String code;
  final String label;

  static SchedulePriority fromCode(String raw) => SchedulePriority.values
      .firstWhere((e) => e.code == raw, orElse: () => SchedulePriority.sedang);
}

enum RecurrencePattern {
  sekali('sekali', 'Sekali'),
  harian('harian', 'Harian'),
  mingguan('mingguan', 'Mingguan'),
  bulanan('bulanan', 'Bulanan');

  const RecurrencePattern(this.code, this.label);
  final String code;
  final String label;

  bool get isRecurring => this != RecurrencePattern.sekali;

  static RecurrencePattern fromCode(String raw) {
    if (raw == 'tidak_berulang') return RecurrencePattern.sekali;
    return RecurrencePattern.values.firstWhere(
      (e) => e.code == raw,
      orElse: () => RecurrencePattern.sekali,
    );
  }
}

enum ScheduleStatus {
  aktif('aktif', 'Belum'),
  selesai('selesai', 'Selesai'),
  terlewat('terlewat', 'Terlewat'),
  dibatalkan('dibatalkan', 'Dibatalkan');

  const ScheduleStatus(this.code, this.label);
  final String code;
  final String label;

  static ScheduleStatus fromCode(String raw) {
    if (raw == 'belum') return ScheduleStatus.aktif;
    return ScheduleStatus.values.firstWhere(
      (e) => e.code == raw,
      orElse: () => ScheduleStatus.aktif,
    );
  }
}

enum RecurrenceEditScope { onlyThis, entireSeries }

/// Entitas domain jadwal kegiatan (pure Dart, immutable).
class Schedule {
  const Schedule({
    required this.id,
    required this.userId,
    required this.title,
    required this.category,
    required this.startTime,
    required this.endTime,
    required this.durationMinutes,
    required this.priority,
    required this.recurrence,
    required this.reminderMinutes,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.location,
    this.notes,
    this.recurrenceDays = const [],
    this.repeatUntil,
    this.seriesId,
    this.deletedAt,
  });

  final String id;
  final String userId;
  final String title;
  final ScheduleCategory category;
  final DateTime startTime;
  final DateTime endTime;
  final int durationMinutes;
  final String? location;
  final String? notes;
  final SchedulePriority priority;
  final RecurrencePattern recurrence;

  /// Hari pengulangan mingguan (1 = Senin .. 7 = Minggu).
  final List<int> recurrenceDays;
  final DateTime? repeatUntil;

  /// Menit pengingat sebelum mulai (`0`, `15`, `30`, atau `60`).
  final int reminderMinutes;
  final ScheduleStatus status;
  final String? seriesId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  bool get isPartOfSeries => seriesId != null && seriesId!.isNotEmpty;

  bool overlapsWith(Schedule other) {
    if (id == other.id) return false;
    return startTime.isBefore(other.endTime) &&
        endTime.isAfter(other.startTime);
  }

  Schedule copyWith({
    String? id,
    String? title,
    ScheduleCategory? category,
    DateTime? startTime,
    DateTime? endTime,
    int? durationMinutes,
    String? location,
    bool clearLocation = false,
    String? notes,
    bool clearNotes = false,
    SchedulePriority? priority,
    RecurrencePattern? recurrence,
    List<int>? recurrenceDays,
    DateTime? repeatUntil,
    bool clearRepeatUntil = false,
    int? reminderMinutes,
    ScheduleStatus? status,
    String? seriesId,
    bool clearSeriesId = false,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) {
    return Schedule(
      id: id ?? this.id,
      userId: userId,
      title: title ?? this.title,
      category: category ?? this.category,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      location: clearLocation ? null : (location ?? this.location),
      notes: clearNotes ? null : (notes ?? this.notes),
      priority: priority ?? this.priority,
      recurrence: recurrence ?? this.recurrence,
      recurrenceDays: recurrenceDays ?? this.recurrenceDays,
      repeatUntil: clearRepeatUntil ? null : (repeatUntil ?? this.repeatUntil),
      reminderMinutes: reminderMinutes ?? this.reminderMinutes,
      status: status ?? this.status,
      seriesId: clearSeriesId ? null : (seriesId ?? this.seriesId),
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }
}

/// Statistik total durasi kegiatan per kategori pada satu periode (FR-SCH-01).
class ScheduleDurationStat {
  const ScheduleDurationStat({
    required this.category,
    required this.totalMinutes,
    required this.count,
  });

  final ScheduleCategory category;
  final int totalMinutes;
  final int count;
}

/// Validasi domain jadwal (pure Dart, UC-05 & FR-SCH-01).
abstract final class ScheduleValidator {
  static Map<String, String> validate(Schedule schedule) {
    final errors = <String, String>{};
    final trimmedTitle = schedule.title.trim();
    if (trimmedTitle.isEmpty) {
      errors['title'] = 'Judul kegiatan wajib diisi.';
    } else if (trimmedTitle.length > 120) {
      errors['title'] = 'Judul maksimal 120 karakter.';
    }
    if (schedule.durationMinutes < 1 ||
        !schedule.endTime.isAfter(schedule.startTime)) {
      errors['duration'] =
          'Waktu selesai harus lebih akhir dari waktu mulai (minimal 1 menit).';
    }
    if (schedule.location != null && schedule.location!.length > 120) {
      errors['location'] = 'Lokasi maksimal 120 karakter.';
    }
    if (schedule.notes != null && schedule.notes!.length > 255) {
      errors['notes'] = 'Catatan maksimal 255 karakter.';
    }
    if (schedule.recurrence == RecurrencePattern.mingguan &&
        schedule.recurrenceDays.isEmpty) {
      errors['recurrenceDays'] =
          'Pilih minimal satu hari untuk pengulangan mingguan.';
    }
    if (schedule.repeatUntil != null) {
      final startDay = DateTime(
        schedule.startTime.year,
        schedule.startTime.month,
        schedule.startTime.day,
      );
      final untilDay = DateTime(
        schedule.repeatUntil!.year,
        schedule.repeatUntil!.month,
        schedule.repeatUntil!.day,
      );
      if (untilDay.isBefore(startDay)) {
        errors['repeatUntil'] =
            'Tanggal berakhir tidak boleh sebelum tanggal mulai.';
      }
    }
    return errors;
  }
}

/// Generator rangkaian kemunculan kegiatan berulang (pure Dart).
abstract final class RecurrenceExpander {
  static List<Schedule> expand(
    Schedule base, {
    int maxOccurrences = 180,
    int defaultWeeksIfNoEnd = 12,
  }) {
    if (!base.recurrence.isRecurring) {
      return [base.copyWith(clearSeriesId: true)];
    }

    final seriesId = base.seriesId ?? IdGenerator.uuidV4();
    final startDate = DateTime(
      base.startTime.year,
      base.startTime.month,
      base.startTime.day,
    );
    final defaultEnd = startDate.add(Duration(days: defaultWeeksIfNoEnd * 7));
    final endLimit = base.repeatUntil != null
        ? DateTime(
            base.repeatUntil!.year,
            base.repeatUntil!.month,
            base.repeatUntil!.day,
          )
        : defaultEnd;

    final duration = base.endTime.difference(base.startTime);
    final results = <Schedule>[];

    DateTime atSameTime(DateTime date) => DateTime(
      date.year,
      date.month,
      date.day,
      base.startTime.hour,
      base.startTime.minute,
    );

    switch (base.recurrence) {
      case RecurrencePattern.sekali:
        break;
      case RecurrencePattern.harian:
        var cursor = startDate;
        while (!cursor.isAfter(endLimit) && results.length < maxOccurrences) {
          final start = atSameTime(cursor);
          results.add(
            base.copyWith(
              id: results.isEmpty ? base.id : IdGenerator.uuidV4(),
              startTime: start,
              endTime: start.add(duration),
              seriesId: seriesId,
            ),
          );
          cursor = cursor.add(const Duration(days: 1));
        }
      case RecurrencePattern.mingguan:
        final days = base.recurrenceDays.toSet();
        if (days.isEmpty) days.add(base.startTime.weekday);
        var cursor = startDate;
        while (!cursor.isAfter(endLimit) && results.length < maxOccurrences) {
          if (days.contains(cursor.weekday)) {
            final start = atSameTime(cursor);
            results.add(
              base.copyWith(
                id: results.isEmpty ? base.id : IdGenerator.uuidV4(),
                startTime: start,
                endTime: start.add(duration),
                seriesId: seriesId,
                recurrenceDays: days.toList()..sort(),
              ),
            );
          }
          cursor = cursor.add(const Duration(days: 1));
        }
      case RecurrencePattern.bulanan:
        final anchorDay = startDate.day;
        var monthOffset = 0;
        while (results.length < maxOccurrences) {
          final candidate = _addMonthsClamped(startDate, monthOffset, anchorDay);
          if (candidate.isAfter(endLimit)) break;
          final start = atSameTime(candidate);
          results.add(
            base.copyWith(
              id: results.isEmpty ? base.id : IdGenerator.uuidV4(),
              startTime: start,
              endTime: start.add(duration),
              seriesId: seriesId,
            ),
          );
          monthOffset++;
        }
    }

    return results.isEmpty ? [base.copyWith(seriesId: seriesId)] : results;
  }

  static DateTime _addMonthsClamped(DateTime base, int months, int anchorDay) {
    final totalMonths = (base.year * 12 + (base.month - 1)) + months;
    final year = totalMonths ~/ 12;
    final month = (totalMonths % 12) + 1;
    final lastDayOfMonth = DateTime(year, month + 1, 0).day;
    final day = anchorDay > lastDayOfMonth ? lastDayOfMonth : anchorDay;
    return DateTime(year, month, day);
  }
}

/// Kontrak repository jadwal (Domain Layer, pure Dart).
abstract interface class ScheduleRepository {
  Future<List<Schedule>> getInRange({
    required String userId,
    required DateTime start,
    required DateTime end,
  });
  Future<Schedule?> getById(String id);
  Future<List<Schedule>> getBySeriesId(String seriesId);
  Future<void> saveOccurrences(List<Schedule> occurrences);
  Future<void> updateSingle(Schedule schedule);
  Future<void> replaceSeries(String seriesId, List<Schedule> occurrences);
  Future<void> updateStatus(String id, ScheduleStatus status);
  Future<List<String>> softDeleteSingle(String id);
  Future<List<String>> softDeleteSeries(String seriesId);
  Future<void> markPastDueAsMissed(String userId, DateTime now);
  Future<List<ScheduleDurationStat>> getDurationStats({
    required String userId,
    required DateTime start,
    required DateTime end,
  });
}
