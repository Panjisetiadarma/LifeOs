import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/date_formatters.dart';
import '../application/schedule_controller.dart';
import '../domain/schedule_models.dart';
import 'schedule_form_sheet.dart';

/// Layar Jadwal & Kegiatan Berulang (FR-SCH-01, `/schedule`).
/// Mendukung mode Harian, Kisi Waktu Mingguan (Timetable), Kalender Bulanan,
/// dan statistik durasi per kategori.
class SchedulePage extends ConsumerWidget {
  const SchedulePage({super.key, this.initialDate});

  final DateTime? initialDate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stateAsync = ref.watch(scheduleControllerProvider);
    final ctrl = ref.read(scheduleControllerProvider.notifier);

    return Scaffold(
      body: stateAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 40),
                const SizedBox(height: 12),
                const Text('Gagal memuat jadwal.'),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () => ref.invalidate(scheduleControllerProvider),
                  child: const Text('Muat Ulang'),
                ),
              ],
            ),
          ),
        ),
        data: (state) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  Expanded(
                    child: SegmentedButton<ScheduleViewMode>(
                      showSelectedIcon: false,
                      segments: ScheduleViewMode.values
                          .map(
                            (m) => ButtonSegment(
                              value: m,
                              label: Text(m.label),
                            ),
                          )
                          .toList(),
                      selected: {state.viewMode},
                      onSelectionChanged: (s) => ctrl.setViewMode(s.first),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    tooltip: 'Statistik durasi bulanan',
                    icon: const Icon(Icons.bar_chart),
                    onPressed: () => _showStatsSheet(context, state),
                  ),
                ],
              ),
            ),
            _PeriodNavigator(state: state),
            const Divider(height: 1),
            Expanded(
              child: switch (state.viewMode) {
                ScheduleViewMode.harian => _DailyView(state: state),
                ScheduleViewMode.mingguan => _WeeklyTimetableView(state: state),
                ScheduleViewMode.bulanan => _MonthlyCalendarView(state: state),
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          final date =
              stateAsync.value?.selectedDate ?? AppDateUtils.dateOnly(DateTime.now());
          showModalBottomSheet<bool>(
            context: context,
            isScrollControlled: true,
            useSafeArea: true,
            builder: (_) => ScheduleFormSheet(initialDate: date),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Jadwal'),
      ),
    );
  }

  void _showStatsSheet(BuildContext context, ScheduleState state) {
    final scheme = Theme.of(context).colorScheme;
    final total = state.totalMonthlyMinutes;
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Statistik Durasi — ${AppDateUtils.formatMonthYear(state.selectedDate)}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Total: ${AppDateUtils.formatDurationMinutes(total)}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            if (state.monthlyStats.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(child: Text('Belum ada kegiatan pada bulan ini.')),
              )
            else
              for (var i = 0; i < state.monthlyStats.length; i++) ...[
                _StatBarRow(
                  stat: state.monthlyStats[i],
                  totalMinutes: total,
                  color: AppTheme.chartAccentAt(scheme, i),
                ),
                const SizedBox(height: 12),
              ],
          ],
        ),
      ),
    );
  }
}

class _StatBarRow extends StatelessWidget {
  const _StatBarRow({
    required this.stat,
    required this.totalMinutes,
    required this.color,
  });

  final ScheduleDurationStat stat;
  final int totalMinutes;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ratio = totalMinutes == 0 ? 0.0 : stat.totalMinutes / totalMinutes;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('${stat.category.label} (${stat.count}x)'),
            Text(
              '${AppDateUtils.formatDurationMinutes(stat.totalMinutes)} (${(ratio * 100).toStringAsFixed(0)}%)',
            ),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: ratio.clamp(0.0, 1.0),
          color: color,
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }
}

class _PeriodNavigator extends ConsumerWidget {
  const _PeriodNavigator({required this.state});

  final ScheduleState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ctrl = ref.read(scheduleControllerProvider.notifier);
    final label = switch (state.viewMode) {
      ScheduleViewMode.harian => AppDateUtils.formatFullDate(state.selectedDate),
      ScheduleViewMode.mingguan => _weekLabel(state.selectedDate),
      ScheduleViewMode.bulanan =>
        AppDateUtils.formatMonthYear(state.selectedDate),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Sebelumnya',
            icon: const Icon(Icons.chevron_left),
            onPressed: () => ctrl.shiftPeriod(-1),
          ),
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () => ctrl.selectDate(DateTime.now()),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Berikutnya',
            icon: const Icon(Icons.chevron_right),
            onPressed: () => ctrl.shiftPeriod(1),
          ),
        ],
      ),
    );
  }

  String _weekLabel(DateTime date) {
    final start = AppDateUtils.startOfWeekMonday(date);
    final end = start.add(const Duration(days: 6));
    return '${AppDateUtils.formatShortDate(start)} – ${AppDateUtils.formatShortDate(end)}';
  }
}

class _DailyView extends ConsumerWidget {
  const _DailyView({required this.state});

  final ScheduleState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dayItems = state.itemsForDay(state.selectedDate);
    if (dayItems.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.event_available_outlined,
                size: 56,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: 12),
              Text(
                'Tidak ada jadwal pada hari ini',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Tekan tombol "+ Jadwal" untuk menambahkan kegiatan baru.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
      itemCount: dayItems.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = dayItems[index];
        final hasOverlap = dayItems.any((other) => item.overlapsWith(other));
        return _ScheduleCard(schedule: item, hasOverlap: hasOverlap);
      },
    );
  }
}

class _WeeklyTimetableView extends ConsumerWidget {
  const _WeeklyTimetableView({required this.state});

  final ScheduleState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weekStart = AppDateUtils.startOfWeekMonday(state.selectedDate);
    final days = List.generate(7, (i) => weekStart.add(Duration(days: i)));
    final ctrl = ref.read(scheduleControllerProvider.notifier);
    final scheme = Theme.of(context).colorScheme;
    final today = AppDateUtils.dateOnly(DateTime.now());

    return GestureDetector(
      onHorizontalDragEnd: (details) {
        final velocity = details.primaryVelocity ?? 0;
        if (velocity < -250) {
          ctrl.shiftPeriod(1);
        } else if (velocity > 250) {
          ctrl.shiftPeriod(-1);
        }
      },
      child: ListView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 96),
        children: [
          for (final day in days) ...[
            Builder(
              builder: (context) {
                final items = state.itemsForDay(day);
                final isToday = AppDateUtils.isSameDay(day, today);
                final isSelected = AppDateUtils.isSameDay(
                  day,
                  state.selectedDate,
                );
                return Card(
                  color: isSelected
                      ? scheme.surfaceContainerHigh
                      : scheme.surfaceContainerLow,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () => ctrl.selectDate(day),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: isToday
                                      ? scheme.primary
                                      : scheme.surfaceContainerHighest,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '${AppDateUtils.dayShortName(day.weekday)}, ${day.day}',
                                  style: Theme.of(context).textTheme.labelLarge
                                      ?.copyWith(
                                        color: isToday
                                            ? scheme.onPrimary
                                            : scheme.onSurface,
                                      ),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                items.isEmpty
                                    ? 'Kosong'
                                    : '${items.length} kegiatan',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: scheme.onSurfaceVariant),
                              ),
                            ],
                          ),
                        ),
                        if (items.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          for (final item in items) ...[
                            _ScheduleCard(
                              schedule: item,
                              compact: true,
                              hasOverlap: items.any(item.overlapsWith),
                            ),
                            const SizedBox(height: 6),
                          ],
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _MonthlyCalendarView extends ConsumerWidget {
  const _MonthlyCalendarView({required this.state});

  final ScheduleState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ctrl = ref.read(scheduleControllerProvider.notifier);
    final scheme = Theme.of(context).colorScheme;
    final firstOfMonth = DateTime(
      state.selectedDate.year,
      state.selectedDate.month,
      1,
    );
    final leadingBlanks = firstOfMonth.weekday - 1; // Senin = 1
    final daysInMonth = DateTime(
      state.selectedDate.year,
      state.selectedDate.month + 1,
      0,
    ).day;
    final totalCells = leadingBlanks + daysInMonth;
    final today = AppDateUtils.dateOnly(DateTime.now());
    final selectedItems = state.itemsForDay(state.selectedDate);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              for (var d = 1; d <= 7; d++)
                Expanded(
                  child: Text(
                    AppDateUtils.dayShortName(d),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1,
            ),
            itemCount: totalCells,
            itemBuilder: (context, index) {
              if (index < leadingBlanks) return const SizedBox.shrink();
              final dayNum = index - leadingBlanks + 1;
              final date = DateTime(
                state.selectedDate.year,
                state.selectedDate.month,
                dayNum,
              );
              final count = state.itemsForDay(date).length;
              final isSelected = AppDateUtils.isSameDay(
                date,
                state.selectedDate,
              );
              final isToday = AppDateUtils.isSameDay(date, today);

              return InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => ctrl.selectDate(date),
                child: Container(
                  margin: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? scheme.primaryContainer
                        : (isToday
                            ? scheme.surfaceContainerHighest
                            : null),
                    border: isToday && !isSelected
                        ? Border.all(color: scheme.primary)
                        : null,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '$dayNum',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: isSelected
                              ? scheme.onPrimaryContainer
                              : scheme.onSurface,
                          fontWeight:
                              isSelected || isToday ? FontWeight.w600 : null,
                        ),
                      ),
                      if (count > 0) ...[
                        const SizedBox(height: 2),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (var i = 0; i < count.clamp(1, 3); i++)
                              Container(
                                width: 4,
                                height: 4,
                                margin: const EdgeInsets.symmetric(horizontal: 1),
                                decoration: BoxDecoration(
                                  color: scheme.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const Divider(height: 16),
        Expanded(
          child: selectedItems.isEmpty
              ? Center(
                  child: Text(
                    'Tidak ada agenda pada ${AppDateUtils.formatDate(state.selectedDate)}.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
                  itemCount: selectedItems.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (_, i) => _ScheduleCard(
                    schedule: selectedItems[i],
                    hasOverlap: selectedItems.any(selectedItems[i].overlapsWith),
                  ),
                ),
        ),
      ],
    );
  }
}

class _ScheduleCard extends ConsumerWidget {
  const _ScheduleCard({
    required this.schedule,
    this.compact = false,
    this.hasOverlap = false,
  });

  final Schedule schedule;
  final bool compact;
  final bool hasOverlap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDone = schedule.status == ScheduleStatus.selesai;
    final isCanceled = schedule.status == ScheduleStatus.dibatalkan;
    final isMissed = schedule.status == ScheduleStatus.terlewat;
    final accent = AppTheme.chartAccentAt(scheme, schedule.category.index);

    return Card(
      color: compact ? scheme.surface : null,
      child: InkWell(
        onTap: () => _openActions(context, ref),
        onLongPress: () => _openActions(context, ref),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 4, color: isMissed ? scheme.error : accent),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(compact ? 10 : 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            '${AppDateUtils.formatTime(schedule.startTime)} – ${AppDateUtils.formatTime(schedule.endTime)}',
                            style: textTheme.labelMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(width: 8),
                          if (schedule.recurrence.isRecurring)
                            Icon(
                              Icons.repeat,
                              size: 16,
                              color: scheme.onSurfaceVariant,
                            ),
                          if (hasOverlap) ...[
                            const SizedBox(width: 6),
                            Tooltip(
                              message: 'Jadwal tumpang tindih',
                              child: Icon(
                                Icons.warning_amber_rounded,
                                size: 16,
                                color: scheme.error,
                              ),
                            ),
                          ],
                          const Spacer(),
                          Text(
                            schedule.status.label,
                            style: textTheme.labelSmall?.copyWith(
                              color: isMissed
                                  ? scheme.error
                                  : (isDone
                                      ? scheme.primary
                                      : scheme.onSurfaceVariant),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        schedule.title,
                        style: textTheme.titleSmall?.copyWith(
                          decoration: isDone || isCanceled
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          Text(
                            schedule.category.label,
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          Text(
                            '• Prioritas ${schedule.priority.label}',
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          if (schedule.location != null &&
                              schedule.location!.isNotEmpty)
                            Text(
                              '• ${schedule.location}',
                              style: textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Checkbox(
                value: isDone,
                onChanged: (checked) {
                  ref
                      .read(scheduleControllerProvider.notifier)
                      .setStatus(
                        schedule,
                        checked == true
                            ? ScheduleStatus.selesai
                            : ScheduleStatus.aktif,
                      );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<RecurrenceEditScope?> _askScope(
    BuildContext context, {
    required String actionLabel,
  }) {
    if (!schedule.isPartOfSeries) {
      return Future.value(RecurrenceEditScope.onlyThis);
    }
    return showDialog<RecurrenceEditScope>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('$actionLabel Jadwal Berulang'),
        content: const Text(
          'Apakah perubahan berlaku untuk kejadian ini saja atau seluruh rangkaian?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () =>
                Navigator.of(context).pop(RecurrenceEditScope.onlyThis),
            child: const Text('Hanya kejadian ini'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(context).pop(RecurrenceEditScope.entireSeries),
            child: const Text('Seluruh rangkaian'),
          ),
        ],
      ),
    );
  }

  void _openActions(BuildContext context, WidgetRef ref) {
    final ctrl = ref.read(scheduleControllerProvider.notifier);
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      builder: (sheetCtx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                schedule.title,
                style: Theme.of(sheetCtx).textTheme.titleMedium,
              ),
              subtitle: Text(
                '${AppDateUtils.formatFullDate(schedule.startTime)} • ${AppDateUtils.formatTime(schedule.startTime)}–${AppDateUtils.formatTime(schedule.endTime)}',
              ),
            ),
            if (schedule.notes != null && schedule.notes!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(schedule.notes!),
                ),
              ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.check_circle_outline),
              title: Text(
                schedule.status == ScheduleStatus.selesai
                    ? 'Tandai Belum Selesai'
                    : 'Tandai Selesai',
              ),
              onTap: () {
                Navigator.of(sheetCtx).pop();
                ctrl.setStatus(
                  schedule,
                  schedule.status == ScheduleStatus.selesai
                      ? ScheduleStatus.aktif
                      : ScheduleStatus.selesai,
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.cancel_outlined),
              title: const Text('Tandai Dibatalkan'),
              onTap: () {
                Navigator.of(sheetCtx).pop();
                ctrl.setStatus(schedule, ScheduleStatus.dibatalkan);
              },
            ),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Ubah Jadwal'),
              onTap: () async {
                Navigator.of(sheetCtx).pop();
                final scope = await _askScope(context, actionLabel: 'Ubah');
                if (scope == null || !context.mounted) return;
                await showModalBottomSheet<bool>(
                  context: context,
                  isScrollControlled: true,
                  useSafeArea: true,
                  builder: (_) => ScheduleFormSheet(
                    initialDate: AppDateUtils.dateOnly(schedule.startTime),
                    existing: schedule,
                    editScope: scope,
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(
                Icons.delete_outline,
                color: Theme.of(sheetCtx).colorScheme.error,
              ),
              title: Text(
                'Hapus Jadwal',
                style: TextStyle(color: Theme.of(sheetCtx).colorScheme.error),
              ),
              onTap: () async {
                Navigator.of(sheetCtx).pop();
                final scope = await _askScope(context, actionLabel: 'Hapus');
                if (scope == null) return;
                await ctrl.deleteSchedule(schedule, scope: scope);
              },
            ),
          ],
        ),
      ),
    );
  }
}
