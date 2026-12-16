import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/date_formatters.dart';
import '../application/goal_controller.dart';
import '../domain/goal_models.dart';
import 'goal_form_sheet.dart';

/// Layar Target & Milestone (FR-GOAL-01, `/goal`).
class GoalPage extends ConsumerWidget {
  const GoalPage({super.key, this.initialGoalId});

  final String? initialGoalId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stateAsync = ref.watch(goalControllerProvider);
    final ctrl = ref.read(goalControllerProvider.notifier);

    ref.listen<AsyncValue<GoalListState>>(goalControllerProvider, (prev, next) {
      final completed = next.value?.justCompletedGoalTitle;
      if (completed != null &&
          completed != prev?.value?.justCompletedGoalTitle) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Selamat! Target "$completed" telah tercapai.')),
        );
      }
    });

    return Scaffold(
      body: stateAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 40),
              const SizedBox(height: 12),
              const Text('Gagal memuat daftar target.'),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: ctrl.refresh,
                child: const Text('Muat Ulang'),
              ),
            ],
          ),
        ),
        data: (state) {
          final visible = state.visibleGoals;
          return Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: [
                    for (final entry in <(String, GoalStatus?)>[
                      ('Aktif', GoalStatus.aktif),
                      ('Tercapai', GoalStatus.tercapai),
                      ('Terlewat', GoalStatus.terlewat),
                      ('Semua', null),
                    ]) ...[
                      ChoiceChip(
                        label: Text(entry.$1),
                        selected: state.filterStatus == entry.$2,
                        onSelected: (_) => ctrl.setFilter(entry.$2),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ],
                ),
              ),
              Expanded(
                child: visible.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.flag_outlined,
                                size: 56,
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Belum ada target pada filter ini',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Tetapkan target numerik, milestone, atau kebiasaan dan pantau progresnya.',
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: ctrl.refresh,
                        child: ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                          itemCount: visible.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 12),
                          itemBuilder: (context, index) =>
                              _GoalCard(goal: visible[index]),
                        ),
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showModalBottomSheet<bool>(
          context: context,
          isScrollControlled: true,
          useSafeArea: true,
          builder: (_) => const GoalFormSheet(),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Target'),
      ),
    );
  }
}

class _GoalCard extends ConsumerWidget {
  const _GoalCard({required this.goal});

  final Goal goal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metrics = goal.metrics();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final ratio = (metrics.percentage / 100).clamp(0.0, 1.0);
    final isMissed = goal.status == GoalStatus.terlewat;
    final isDone = goal.status == GoalStatus.tercapai;
    final unitSuffix = goal.unit.isEmpty ? '' : ' ${goal.unit}';

    return Card(
      child: InkWell(
        onTap: () => _openDetail(context, goal.id),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              SizedBox(
                width: 56,
                height: 56,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: ratio,
                      strokeWidth: 6,
                      backgroundColor: scheme.surfaceContainerHighest,
                      color: isMissed
                          ? scheme.error
                          : (isDone ? scheme.primary : scheme.secondary),
                    ),
                    Center(
                      child: Text(
                        '${metrics.percentage.clamp(0, 100).toStringAsFixed(0)}%',
                        style: textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            goal.title,
                            style: textTheme.titleMedium,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          goal.status.label,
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
                      '${AppDateUtils.formatNumber(metrics.effectiveCurrent)} / ${AppDateUtils.formatNumber(metrics.effectiveTarget)}$unitSuffix • ${goal.type.label}',
                      style: textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 12,
                      runSpacing: 4,
                      children: [
                        if (metrics.remainingDays != null)
                          Text(
                            metrics.remainingDays! >= 0
                                ? 'Sisa ${metrics.remainingDays} hari'
                                : 'Lewat ${metrics.remainingDays!.abs()} hari',
                            style: textTheme.bodySmall?.copyWith(
                              color: isMissed
                                  ? scheme.error
                                  : scheme.onSurfaceVariant,
                            ),
                          ),
                        if (goal.type == GoalType.kebiasaan)
                          Text(
                            'Streak: ${metrics.currentStreak} hari',
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.primary,
                            ),
                          )
                        else if (metrics.requiredDailyRate != null &&
                            metrics.requiredDailyRate! > 0)
                          Text(
                            'Laju butuh: ${AppDateUtils.formatNumber(metrics.requiredDailyRate!, decimals: 1)}$unitSuffix/hari',
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openDetail(BuildContext context, String goalId) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => _GoalDetailPage(goalId: goalId)),
    );
  }
}

class _GoalDetailPage extends ConsumerWidget {
  const _GoalDetailPage({required this.goalId});

  final String goalId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stateAsync = ref.watch(goalControllerProvider);
    final goal = stateAsync.value?.goals
        .where((g) => g.id == goalId)
        .firstOrNull;
    final ctrl = ref.read(goalControllerProvider.notifier);

    if (goal == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detail Target')),
        body: const Center(child: Text('Target tidak ditemukan.')),
      );
    }

    final metrics = goal.metrics();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final unitSuffix = goal.unit.isEmpty ? '' : ' ${goal.unit}';
    final today = AppDateUtils.dateOnly(DateTime.now());
    final todayIso = GoalProgressCalculator.isoDay(today);
    final checkedToday = goal.habitDates.contains(todayIso);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Target'),
        actions: [
          IconButton(
            tooltip: 'Ubah target',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => showModalBottomSheet<bool>(
              context: context,
              isScrollControlled: true,
              useSafeArea: true,
              builder: (_) => GoalFormSheet(existing: goal),
            ),
          ),
          IconButton(
            tooltip: 'Hapus target',
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Hapus Target?'),
                  content: Text('Target "${goal.title}" akan dihapus.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(false),
                      child: const Text('Batal'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.of(ctx).pop(true),
                      child: const Text('Hapus'),
                    ),
                  ],
                ),
              );
              if (confirmed == true) {
                await ctrl.deleteGoal(goal.id);
                if (context.mounted) Navigator.of(context).pop();
              }
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(goal.title, style: textTheme.headlineSmall),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              Chip(label: Text(goal.category.label)),
              Chip(label: Text(goal.type.label)),
              Chip(label: Text(goal.status.label)),
            ],
          ),
          if (goal.description != null && goal.description!.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(goal.description!, style: textTheme.bodyMedium),
          ],
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Capaian', style: textTheme.titleSmall),
                      Text(
                        '${metrics.percentage.toStringAsFixed(1)}%',
                        style: textTheme.titleLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: (metrics.percentage / 100).clamp(0.0, 1.0),
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  const SizedBox(height: 12),
                  _MetricRow(
                    label: 'Saat ini / Target',
                    value:
                        '${AppDateUtils.formatNumber(metrics.effectiveCurrent)} / ${AppDateUtils.formatNumber(metrics.effectiveTarget)}$unitSuffix',
                  ),
                  _MetricRow(
                    label: 'Sisa nilai',
                    value:
                        '${AppDateUtils.formatNumber(metrics.remainingValue)}$unitSuffix',
                  ),
                  _MetricRow(
                    label: 'Tenggat',
                    value: goal.deadline == null
                        ? 'Tidak ada'
                        : AppDateUtils.formatDate(goal.deadline!),
                  ),
                  if (metrics.requiredDailyRate != null)
                    _MetricRow(
                      label: 'Laju harian dibutuhkan',
                      value:
                          '${AppDateUtils.formatNumber(metrics.requiredDailyRate!, decimals: 2)}$unitSuffix/hari',
                    ),
                  if (metrics.estimatedCompletionDate != null)
                    _MetricRow(
                      label: 'Perkiraan tercapai',
                      value: AppDateUtils.formatDate(
                        metrics.estimatedCompletionDate!,
                      ),
                    ),
                  if (goal.completedAt != null)
                    _MetricRow(
                      label: 'Tanggal selesai',
                      value: AppDateUtils.formatDate(goal.completedAt!),
                    ),
                  _MetricRow(
                    label: 'Sumber progres',
                    value: goal.progressSource.label,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (goal.progressSource == GoalProgressSource.tracker)
            FilledButton.tonalIcon(
              onPressed: ctrl.refresh,
              icon: const Icon(Icons.sync),
              label: const Text('Sinkronkan dari Custom Tracker'),
            ),
          if (goal.type == GoalType.numerik &&
              goal.progressSource == GoalProgressSource.manual) ...[
            FilledButton.icon(
              onPressed: () => _showUpdateProgressDialog(context, ref, goal),
              icon: const Icon(Icons.trending_up),
              label: const Text('Perbarui Progres'),
            ),
          ],
          if (goal.type == GoalType.milestone) ...[
            Text('Milestone', style: textTheme.titleMedium),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  for (final m in goal.milestones)
                    CheckboxListTile(
                      value: m.isCompleted,
                      title: Text(
                        m.title,
                        style: TextStyle(
                          decoration:
                              m.isCompleted ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      subtitle: m.completedAt != null
                          ? Text(
                              'Selesai ${AppDateUtils.formatDate(m.completedAt!)}',
                            )
                          : null,
                      onChanged: (_) => ctrl.toggleMilestone(goal, m.id),
                    ),
                ],
              ),
            ),
          ],
          if (goal.type == GoalType.kebiasaan) ...[
            if (goal.progressSource == GoalProgressSource.manual)
              FilledButton.icon(
                onPressed: () => ctrl.toggleHabitDate(goal, today),
                icon: Icon(
                  checkedToday ? Icons.check_circle : Icons.add_task,
                ),
                label: Text(
                  checkedToday ? 'Sudah Check-in Hari Ini' : 'Check-in Hari Ini',
                ),
              ),
            const SizedBox(height: 16),
            Text('Kalender Konsistensi (28 Hari)', style: textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              'Streak saat ini: ${metrics.currentStreak} hari • Terpanjang: ${metrics.longestStreak} hari',
              style: textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
              ),
              itemCount: 28,
              itemBuilder: (context, index) {
                final day = today.subtract(Duration(days: 27 - index));
                final iso = GoalProgressCalculator.isoDay(day);
                final done = goal.habitDates.contains(iso);
                return InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: goal.progressSource == GoalProgressSource.manual
                      ? () => ctrl.toggleHabitDate(goal, day)
                      : null,
                  child: Container(
                    decoration: BoxDecoration(
                      color: done
                          ? scheme.primary
                          : scheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${day.day}',
                      style: textTheme.labelMedium?.copyWith(
                        color: done ? scheme.onPrimary : scheme.onSurface,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _showUpdateProgressDialog(
    BuildContext context,
    WidgetRef ref,
    Goal goal,
  ) async {
    final inputCtrl = TextEditingController(
      text: goal.currentValue.toString(),
    );
    var addMode = false;
    final result = await showDialog<double>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Perbarui Progres'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: false, label: Text('Nilai Total')),
                  ButtonSegment(value: true, label: Text('Tambah (+)')),
                ],
                selected: {addMode},
                onSelectionChanged: (s) {
                  setLocal(() {
                    addMode = s.first;
                    inputCtrl.text = addMode ? '' : goal.currentValue.toString();
                  });
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: inputCtrl,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: addMode ? 'Tambahan' : 'Nilai Saat Ini',
                  suffixText: goal.unit.isEmpty ? null : goal.unit,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () {
                final parsed = double.tryParse(
                  inputCtrl.text.replaceAll(',', '.').trim(),
                );
                if (parsed == null) return;
                Navigator.of(ctx).pop(
                  addMode ? goal.currentValue + parsed : parsed,
                );
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
    if (result != null) {
      await ref
          .read(goalControllerProvider.notifier)
          .updateNumericProgress(goal, result);
    }
  }
}

class _MetricRow extends StatelessWidget {
  const _MetricRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
