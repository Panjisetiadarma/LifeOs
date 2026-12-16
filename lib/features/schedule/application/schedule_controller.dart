import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/di/providers.dart';
import '../../../core/utils/date_formatters.dart';
import '../../notification/application/notification_controller.dart';
import '../domain/schedule_models.dart';

enum ScheduleViewMode {
  harian('Harian'),
  mingguan('Mingguan'),
  bulanan('Kalender');

  const ScheduleViewMode(this.label);
  final String label;
}

class ScheduleState {
  const ScheduleState({
    required this.selectedDate,
    required this.viewMode,
    required this.items,
    required this.monthlyStats,
  });

  final DateTime selectedDate;
  final ScheduleViewMode viewMode;

  /// Seluruh jadwal pada rentang bulan terpilih (cukup untuk harian, mingguan, kalender).
  final List<Schedule> items;
  final List<ScheduleDurationStat> monthlyStats;

  List<Schedule> itemsForDay(DateTime day) =>
      items.where((s) => AppDateUtils.isSameDay(s.startTime, day)).toList()
        ..sort((a, b) => a.startTime.compareTo(b.startTime));

  int get totalMonthlyMinutes =>
      monthlyStats.fold<int>(0, (sum, s) => sum + s.totalMinutes);
}

class ScheduleController extends AsyncNotifier<ScheduleState> {
  DateTime _selectedDate = AppDateUtils.dateOnly(DateTime.now());
  ScheduleViewMode _viewMode = ScheduleViewMode.harian;

  @override
  Future<ScheduleState> build() async => _load();

  Future<ScheduleState> _load() async {
    final repo = ref.read(scheduleRepositoryProvider);
    final userId = ref.read(activeUserIdProvider);
    await repo.markPastDueAsMissed(userId, DateTime.now());

    // Muat 1 bulan penuh plus 7 hari buffer sebelum & sesudah agar kisi mingguan lintas bulan tetap terisi.
    final monthStart = DateTime(_selectedDate.year, _selectedDate.month, 1);
    final monthEnd = DateTime(_selectedDate.year, _selectedDate.month + 1, 1);
    final rangeStart = monthStart.subtract(const Duration(days: 7));
    final rangeEnd = monthEnd.add(const Duration(days: 7));

    final results = await (
      repo.getInRange(userId: userId, start: rangeStart, end: rangeEnd),
      repo.getDurationStats(userId: userId, start: monthStart, end: monthEnd),
    ).wait;

    return ScheduleState(
      selectedDate: _selectedDate,
      viewMode: _viewMode,
      items: results.$1,
      monthlyStats: results.$2,
    );
  }

  Future<void> selectDate(DateTime date) async {
    _selectedDate = AppDateUtils.dateOnly(date);
    state = await AsyncValue.guard(_load);
  }

  Future<void> setViewMode(ScheduleViewMode mode) async {
    _viewMode = mode;
    final current = state.value;
    if (current != null) {
      state = AsyncData(
        ScheduleState(
          selectedDate: current.selectedDate,
          viewMode: mode,
          items: current.items,
          monthlyStats: current.monthlyStats,
        ),
      );
    } else {
      state = await AsyncValue.guard(_load);
    }
  }

  Future<void> shiftPeriod(int delta) async {
    final next = switch (_viewMode) {
      ScheduleViewMode.harian => _selectedDate.add(Duration(days: delta)),
      ScheduleViewMode.mingguan => _selectedDate.add(Duration(days: delta * 7)),
      ScheduleViewMode.bulanan => DateTime(
        _selectedDate.year,
        _selectedDate.month + delta,
        1,
      ),
    };
    await selectDate(next);
  }

  Future<void> saveNew(Schedule schedule) async {
    final repo = ref.read(scheduleRepositoryProvider);
    final notif = ref.read(notificationServiceProvider);
    final occurrences = RecurrenceExpander.expand(
      schedule,
      maxOccurrences: AppConstants.maxRecurrenceOccurrences,
    );
    await repo.saveOccurrences(occurrences);
    // Jadwalkan maksimal 30 kemunculan terdekat agar tidak membanjiri AlarmManager OS.
    for (final occ in occurrences.take(30)) {
      await notif.scheduleForSchedule(occ);
    }
    state = await AsyncValue.guard(_load);
  }

  Future<void> updateSchedule(
    Schedule updated, {
    required RecurrenceEditScope scope,
    String? originalSeriesId,
  }) async {
    final repo = ref.read(scheduleRepositoryProvider);
    final notif = ref.read(notificationServiceProvider);
    final seriesId = originalSeriesId ?? updated.seriesId;

    if (scope == RecurrenceEditScope.entireSeries &&
        seriesId != null &&
        seriesId.isNotEmpty) {
      final oldItems = await repo.getBySeriesId(seriesId);
      for (final old in oldItems) {
        await notif.cancelForSchedule(old.id);
      }
      final occurrences = RecurrenceExpander.expand(
        updated.copyWith(seriesId: seriesId),
        maxOccurrences: AppConstants.maxRecurrenceOccurrences,
      );
      await repo.replaceSeries(seriesId, occurrences);
      for (final occ in occurrences.take(30)) {
        await notif.scheduleForSchedule(occ);
      }
    } else {
      await repo.updateSingle(updated);
      await notif.scheduleForSchedule(updated);
    }
    state = await AsyncValue.guard(_load);
  }

  Future<void> setStatus(Schedule schedule, ScheduleStatus status) async {
    final repo = ref.read(scheduleRepositoryProvider);
    final notif = ref.read(notificationServiceProvider);
    await repo.updateStatus(schedule.id, status);
    if (status == ScheduleStatus.aktif) {
      await notif.scheduleForSchedule(schedule.copyWith(status: status));
    } else {
      await notif.cancelForSchedule(schedule.id);
    }
    state = await AsyncValue.guard(_load);
  }

  Future<void> deleteSchedule(
    Schedule schedule, {
    required RecurrenceEditScope scope,
  }) async {
    final repo = ref.read(scheduleRepositoryProvider);
    final notif = ref.read(notificationServiceProvider);
    final List<String> deletedIds;
    if (scope == RecurrenceEditScope.entireSeries && schedule.isPartOfSeries) {
      deletedIds = await repo.softDeleteSeries(schedule.seriesId!);
    } else {
      deletedIds = await repo.softDeleteSingle(schedule.id);
    }
    for (final id in deletedIds) {
      await notif.cancelForSchedule(id);
    }
    state = await AsyncValue.guard(_load);
  }
}

final scheduleControllerProvider =
    AsyncNotifierProvider<ScheduleController, ScheduleState>(
      ScheduleController.new,
    );
