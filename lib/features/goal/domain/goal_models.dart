/// Kategori target (FR-GOAL-01, SRS 5.1).
enum GoalCategory {
  keuangan('keuangan', 'Keuangan'),
  akademik('akademik', 'Akademik'),
  kesehatan('kesehatan', 'Kesehatan'),
  pribadi('pribadi', 'Pribadi');

  const GoalCategory(this.code, this.label);
  final String code;
  final String label;

  static GoalCategory fromCode(String raw) => GoalCategory.values.firstWhere(
    (e) => e.code == raw,
    orElse: () => GoalCategory.pribadi,
  );
}

enum GoalType {
  numerik('numerik', 'Numerik'),
  milestone('milestone', 'Milestone'),
  kebiasaan('kebiasaan', 'Kebiasaan');

  const GoalType(this.code, this.label);
  final String code;
  final String label;

  static GoalType fromCode(String raw) => GoalType.values.firstWhere(
    (e) => e.code == raw,
    orElse: () => GoalType.numerik,
  );
}

enum GoalProgressSource {
  manual('manual', 'Input Manual'),
  tracker('tracker', 'Otomatis dari Custom Tracker'),
  transaksi('transaksi', 'Otomatis dari Transaksi');

  const GoalProgressSource(this.code, this.label);
  final String code;
  final String label;

  static GoalProgressSource fromCode(String raw) =>
      GoalProgressSource.values.firstWhere(
        (e) => e.code == raw,
        orElse: () => GoalProgressSource.manual,
      );
}

enum GoalStatus {
  aktif('aktif', 'Aktif'),
  tercapai('tercapai', 'Tercapai'),
  terlewat('terlewat', 'Terlewat'),
  diarsipkan('diarsipkan', 'Diarsipkan');

  const GoalStatus(this.code, this.label);
  final String code;
  final String label;

  static GoalStatus fromCode(String raw) {
    if (raw == 'berjalan') return GoalStatus.aktif;
    if (raw == 'gagal') return GoalStatus.terlewat;
    return GoalStatus.values.firstWhere(
      (e) => e.code == raw,
      orElse: () => GoalStatus.aktif,
    );
  }
}

/// Tahapan antara untuk target bertipe `milestone` (FR-GOAL-01).
class GoalMilestone {
  const GoalMilestone({
    required this.id,
    required this.title,
    this.value = 1,
    this.isCompleted = false,
    this.completedAt,
  });

  final String id;
  final String title;
  final double value;
  final bool isCompleted;
  final DateTime? completedAt;

  GoalMilestone copyWith({
    String? title,
    double? value,
    bool? isCompleted,
    DateTime? completedAt,
    bool clearCompletedAt = false,
  }) {
    return GoalMilestone(
      id: id,
      title: title ?? this.title,
      value: value ?? this.value,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt:
          clearCompletedAt ? null : (completedAt ?? this.completedAt),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'value': value,
    'isCompleted': isCompleted,
    'completedAt': completedAt?.toIso8601String(),
  };

  factory GoalMilestone.fromJson(Map<String, dynamic> json) {
    return GoalMilestone(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      value: (json['value'] as num?)?.toDouble() ?? 1,
      isCompleted: json['isCompleted'] as bool? ?? false,
      completedAt: json['completedAt'] != null
          ? DateTime.tryParse(json['completedAt'] as String)
          : null,
    );
  }
}

/// Entitas domain target (pure Dart, immutable).
class Goal {
  const Goal({
    required this.id,
    required this.userId,
    required this.title,
    required this.category,
    required this.type,
    required this.initialValue,
    required this.targetValue,
    required this.currentValue,
    required this.unit,
    required this.startDate,
    required this.progressSource,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.description,
    this.deadline,
    this.referenceId,
    this.referenceFieldId,
    this.milestones = const [],
    this.habitDates = const [],
    this.completedAt,
    this.deletedAt,
  });

  final String id;
  final String userId;
  final String title;
  final String? description;
  final GoalCategory category;
  final GoalType type;
  final double initialValue;
  final double targetValue;
  final double currentValue;
  final String unit;
  final DateTime startDate;
  final DateTime? deadline;
  final GoalProgressSource progressSource;

  /// ID tracker (atau kategori transaksi) bila `progressSource != manual`.
  final String? referenceId;

  /// ID kolom numerik tracker bila `progressSource == tracker`.
  final String? referenceFieldId;
  final List<GoalMilestone> milestones;

  /// Tanggal ISO (`YYYY-MM-DD`) check-in kebiasaan untuk tipe `kebiasaan`.
  final List<String> habitDates;
  final GoalStatus status;
  final DateTime? completedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  GoalMetrics metrics({DateTime? now}) =>
      GoalProgressCalculator.calculate(this, now: now ?? DateTime.now());

  Goal copyWith({
    String? title,
    String? description,
    bool clearDescription = false,
    GoalCategory? category,
    GoalType? type,
    double? initialValue,
    double? targetValue,
    double? currentValue,
    String? unit,
    DateTime? startDate,
    DateTime? deadline,
    bool clearDeadline = false,
    GoalProgressSource? progressSource,
    String? referenceId,
    bool clearReferenceId = false,
    String? referenceFieldId,
    bool clearReferenceFieldId = false,
    List<GoalMilestone>? milestones,
    List<String>? habitDates,
    GoalStatus? status,
    DateTime? completedAt,
    bool clearCompletedAt = false,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) {
    return Goal(
      id: id,
      userId: userId,
      title: title ?? this.title,
      description:
          clearDescription ? null : (description ?? this.description),
      category: category ?? this.category,
      type: type ?? this.type,
      initialValue: initialValue ?? this.initialValue,
      targetValue: targetValue ?? this.targetValue,
      currentValue: currentValue ?? this.currentValue,
      unit: unit ?? this.unit,
      startDate: startDate ?? this.startDate,
      deadline: clearDeadline ? null : (deadline ?? this.deadline),
      progressSource: progressSource ?? this.progressSource,
      referenceId:
          clearReferenceId ? null : (referenceId ?? this.referenceId),
      referenceFieldId: clearReferenceFieldId
          ? null
          : (referenceFieldId ?? this.referenceFieldId),
      milestones: milestones ?? this.milestones,
      habitDates: habitDates ?? this.habitDates,
      status: status ?? this.status,
      completedAt:
          clearCompletedAt ? null : (completedAt ?? this.completedAt),
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }
}

/// Hasil perhitungan progres target (FR-GOAL-01).
class GoalMetrics {
  const GoalMetrics({
    required this.effectiveCurrent,
    required this.effectiveTarget,
    required this.percentage,
    required this.remainingValue,
    required this.remainingDays,
    required this.requiredDailyRate,
    required this.estimatedCompletionDate,
    required this.currentStreak,
    required this.longestStreak,
  });

  final double effectiveCurrent;
  final double effectiveTarget;

  /// Persentase `0..100+` (gunakan `.clamp(0, 100) / 100` untuk progress bar).
  final double percentage;
  final double remainingValue;
  final int? remainingDays;
  final double? requiredDailyRate;
  final DateTime? estimatedCompletionDate;
  final int currentStreak;
  final int longestStreak;
}

abstract final class GoalProgressCalculator {
  static GoalMetrics calculate(Goal goal, {required DateTime now}) {
    final today = DateTime(now.year, now.month, now.day);
    final start = DateTime(
      goal.startDate.year,
      goal.startDate.month,
      goal.startDate.day,
    );

    final double effectiveCurrent;
    final double effectiveTarget;
    final double effectiveInitial;

    switch (goal.type) {
      case GoalType.milestone:
        if (goal.milestones.isEmpty) {
          effectiveInitial = 0;
          effectiveCurrent = goal.currentValue;
          effectiveTarget = goal.targetValue <= 0 ? 1 : goal.targetValue;
        } else {
          final totalWeight = goal.milestones.fold<double>(
            0,
            (sum, m) => sum + (m.value > 0 ? m.value : 1),
          );
          final doneWeight = goal.milestones
              .where((m) => m.isCompleted)
              .fold<double>(0, (sum, m) => sum + (m.value > 0 ? m.value : 1));
          effectiveInitial = 0;
          effectiveCurrent = doneWeight;
          effectiveTarget = totalWeight;
        }
      case GoalType.kebiasaan:
        effectiveInitial = 0;
        effectiveCurrent = goal.habitDates.toSet().length.toDouble();
        effectiveTarget = goal.targetValue <= 0 ? 1 : goal.targetValue;
      case GoalType.numerik:
        effectiveInitial = goal.initialValue;
        effectiveCurrent = goal.currentValue;
        effectiveTarget = goal.targetValue;
    }

    final span = effectiveTarget - effectiveInitial;
    final gained = effectiveCurrent - effectiveInitial;
    final double percentage;
    if (span <= 0) {
      percentage = effectiveCurrent >= effectiveTarget ? 100 : 0;
    } else {
      percentage = (gained / span) * 100;
    }
    final remaining = (effectiveTarget - effectiveCurrent).clamp(
      0.0,
      double.infinity,
    );

    int? remainingDays;
    double? requiredDailyRate;
    if (goal.deadline != null) {
      final dl = DateTime(
        goal.deadline!.year,
        goal.deadline!.month,
        goal.deadline!.day,
      );
      remainingDays = dl.difference(today).inDays;
      if (remaining > 0 && remainingDays > 0) {
        requiredDailyRate = remaining / remainingDays;
      } else if (remaining > 0 && remainingDays == 0) {
        requiredDailyRate = remaining;
      } else {
        requiredDailyRate = 0;
      }
    }

    DateTime? estimatedCompletion;
    if (remaining <= 0) {
      estimatedCompletion = goal.completedAt ?? today;
    } else if (gained > 0) {
      final elapsedDays = (today.difference(start).inDays + 1).clamp(1, 100000);
      final currentDailyRate = gained / elapsedDays;
      if (currentDailyRate > 0) {
        final daysNeeded = (remaining / currentDailyRate).ceil();
        if (daysNeeded <= 36500) {
          estimatedCompletion = today.add(Duration(days: daysNeeded));
        }
      }
    }

    final streaks = calculateHabitStreaks(goal.habitDates, today);
    return GoalMetrics(
      effectiveCurrent: effectiveCurrent,
      effectiveTarget: effectiveTarget,
      percentage: percentage.clamp(0.0, 9999.0),
      remainingValue: remaining,
      remainingDays: remainingDays,
      requiredDailyRate: requiredDailyRate,
      estimatedCompletionDate: estimatedCompletion,
      currentStreak: streaks.current,
      longestStreak: streaks.longest,
    );
  }

  static GoalStatus evaluateStatus(Goal goal, {required DateTime now}) {
    if (goal.status == GoalStatus.diarsipkan) return GoalStatus.diarsipkan;
    final metrics = calculate(goal, now: now);
    if (metrics.percentage >= 100) return GoalStatus.tercapai;
    if (goal.deadline != null) {
      final today = DateTime(now.year, now.month, now.day);
      final dl = DateTime(
        goal.deadline!.year,
        goal.deadline!.month,
        goal.deadline!.day,
      );
      if (dl.isBefore(today)) return GoalStatus.terlewat;
    }
    return GoalStatus.aktif;
  }

  static ({int current, int longest}) calculateHabitStreaks(
    List<String> isoDates,
    DateTime today,
  ) {
    if (isoDates.isEmpty) return (current: 0, longest: 0);
    final parsed = <DateTime>{};
    for (final raw in isoDates) {
      final dt = DateTime.tryParse(raw);
      if (dt != null) {
        parsed.add(DateTime(dt.year, dt.month, dt.day));
      }
    }
    if (parsed.isEmpty) return (current: 0, longest: 0);
    final sorted = parsed.toList()..sort();

    var longest = 1;
    var run = 1;
    for (var i = 1; i < sorted.length; i++) {
      if (sorted[i].difference(sorted[i - 1]).inDays == 1) {
        run++;
        if (run > longest) longest = run;
      } else {
        run = 1;
      }
    }

    final normalizedToday = DateTime(today.year, today.month, today.day);
    final yesterday = normalizedToday.subtract(const Duration(days: 1));
    DateTime? cursor;
    if (parsed.contains(normalizedToday)) {
      cursor = normalizedToday;
    } else if (parsed.contains(yesterday)) {
      cursor = yesterday;
    }

    var current = 0;
    while (cursor != null && parsed.contains(cursor)) {
      current++;
      cursor = cursor.subtract(const Duration(days: 1));
    }

    return (current: current, longest: longest);
  }

  static String isoDay(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
}

abstract final class GoalValidator {
  static Map<String, String> validate(Goal goal) {
    final errors = <String, String>{};
    if (goal.title.trim().isEmpty) {
      errors['title'] = 'Judul target wajib diisi.';
    } else if (goal.title.trim().length > 120) {
      errors['title'] = 'Judul maksimal 120 karakter.';
    }
    if (goal.description != null && goal.description!.length > 500) {
      errors['description'] = 'Deskripsi maksimal 500 karakter.';
    }
    if (goal.type == GoalType.numerik && goal.targetValue <= goal.initialValue) {
      errors['targetValue'] = 'Nilai target harus lebih besar dari nilai awal.';
    }
    if (goal.type == GoalType.kebiasaan && goal.targetValue <= 0) {
      errors['targetValue'] = 'Target jumlah hari kebiasaan harus > 0.';
    }
    if (goal.type == GoalType.milestone && goal.milestones.isEmpty) {
      errors['milestones'] = 'Tambahkan minimal satu milestone.';
    }
    if (goal.deadline != null && goal.deadline!.isBefore(goal.startDate)) {
      errors['deadline'] = 'Tenggat tidak boleh sebelum tanggal mulai.';
    }
    if (goal.progressSource == GoalProgressSource.tracker &&
        (goal.referenceId == null || goal.referenceId!.isEmpty)) {
      errors['referenceId'] = 'Pilih Custom Tracker sumber progres.';
    }
    return errors;
  }
}

/// Kontrak repository target (Domain Layer, pure Dart).
abstract interface class GoalRepository {
  Future<List<Goal>> getAll({required String userId, GoalStatus? status});
  Future<Goal?> getById(String id);
  Future<void> save(Goal goal);
  Future<void> update(Goal goal);
  Future<void> softDelete(String id);
  Future<List<Goal>> syncTrackerSourcedGoals({
    required String userId,
    required DateTime now,
  });
}
