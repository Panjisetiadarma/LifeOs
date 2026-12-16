import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/date_formatters.dart';
import '../application/tracker_controller.dart';
import '../domain/tracker_models.dart';
import 'tracker_list_page.dart';
import 'tracker_record_form_page.dart';

/// Layar rincian Custom Tracker (`/tracker/:id`, FR-TRK-02 & FR-TRK-03).
/// Mendukung 4 mode tampilan (Tabel, Kartu, Kalender, Grafik), agregasi,
/// filter/sort/pencarian, tampilan tersimpan, sembunyikan kolom, dan aksi batch.
class TrackerDetailPage extends ConsumerStatefulWidget {
  const TrackerDetailPage({super.key, required this.trackerId});

  final String trackerId;

  @override
  ConsumerState<TrackerDetailPage> createState() => _TrackerDetailPageState();
}

class _TrackerDetailPageState extends ConsumerState<TrackerDetailPage> {
  final _searchCtrl = TextEditingController();
  DateTime _calendarMonth = AppDateUtils.dateOnly(DateTime.now());
  DateTime _calendarSelected = AppDateUtils.dateOnly(DateTime.now());
  String _chartGranularity = 'harian';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _exportCsv(
    BuildContext context,
    TrackerDetailController ctrl, {
    Set<String>? onlyIds,
  }) async {
    try {
      final file = await ctrl.exportCsvFile(onlyRecordIds: onlyIds);
      if (!context.mounted) return;
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          text: 'Ekspor CSV dari LifeOS',
        ),
      );
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal mengekspor data ke CSV.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = trackerDetailControllerProvider(widget.trackerId);
    final stateAsync = ref.watch(provider);
    final ctrl = ref.read(provider.notifier);

    return stateAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (err, _) => Scaffold(
        appBar: AppBar(title: const Text('Tracker')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 40),
              const SizedBox(height: 12),
              const Text('Tracker tidak dapat dimuat.'),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: ctrl.refresh,
                child: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      ),
      data: (state) {
        final tracker = state.tracker;
        return Scaffold(
          appBar: state.isSelectionMode
              ? AppBar(
                  leading: IconButton(
                    tooltip: 'Batal pilih',
                    icon: const Icon(Icons.close),
                    onPressed: ctrl.clearSelection,
                  ),
                  title: Text('${state.selectedRecordIds.length} dipilih'),
                  actions: [
                    IconButton(
                      tooltip: 'Ekspor CSV terpilih',
                      icon: const Icon(Icons.ios_share),
                      onPressed: () => _exportCsv(
                        context,
                        ctrl,
                        onlyIds: state.selectedRecordIds,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Hapus terpilih',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        final ok = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Hapus Catatan Terpilih?'),
                            content: Text(
                              '${state.selectedRecordIds.length} catatan akan dihapus.',
                            ),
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
                        if (ok == true) {
                          await ctrl.deleteRecords(
                            state.selectedRecordIds.toList(),
                          );
                        }
                      },
                    ),
                  ],
                )
              : AppBar(
                  title: Text(tracker.name),
                  actions: [
                    IconButton(
                      tooltip: 'Filter & Urutkan',
                      icon: Badge(
                        isLabelVisible: state.filter.isActive,
                        child: const Icon(Icons.filter_list),
                      ),
                      onPressed: () => _showFilterSheet(context, state, ctrl),
                    ),
                    if (state.viewMode == TrackerViewMode.tabel)
                      IconButton(
                        tooltip: 'Sembunyikan/tampilkan kolom',
                        icon: const Icon(Icons.view_column_outlined),
                        onPressed: () => _showColumnsDialog(context, state, ctrl),
                      ),
                    PopupMenuButton<String>(
                      onSelected: (action) async {
                        if (action == 'edit') {
                          await context.push(
                            AppRoutes.trackerBuilderPath(trackerId: tracker.id),
                          );
                          await ctrl.refresh();
                        } else if (action == 'export') {
                          await _exportCsv(context, ctrl);
                        } else if (action == 'save_view') {
                          await _showSaveViewDialog(context, ctrl);
                        } else if (action == 'delete') {
                          final confirmed = await confirmDeleteTracker(
                            context,
                            tracker,
                          );
                          if (confirmed) {
                            await ref
                                .read(trackerListControllerProvider.notifier)
                                .softDelete(tracker.id);
                            if (context.mounted) context.pop();
                          }
                        }
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: 'edit',
                          child: Text('Ubah Skema Kolom'),
                        ),
                        PopupMenuItem(
                          value: 'save_view',
                          child: Text('Simpan Tampilan Ini'),
                        ),
                        PopupMenuItem(
                          value: 'export',
                          child: Text('Ekspor ke CSV'),
                        ),
                        PopupMenuItem(
                          value: 'delete',
                          child: Text('Hapus Tracker'),
                        ),
                      ],
                    ),
                  ],
                ),
          body: Column(
            children: [
              _AggregationBanner(state: state, ctrl: ctrl),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: TextField(
                  controller: _searchCtrl,
                  decoration: InputDecoration(
                    hintText: 'Cari di seluruh kolom...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchCtrl.text.isNotEmpty
                        ? IconButton(
                            tooltip: 'Bersihkan pencarian',
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchCtrl.clear();
                              ctrl.setSearchQuery('');
                            },
                          )
                        : null,
                    isDense: true,
                  ),
                  onSubmitted: ctrl.setSearchQuery,
                ),
              ),
              if (state.savedViews.isNotEmpty)
                SizedBox(
                  height: 44,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: state.savedViews.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (_, i) {
                      final v = state.savedViews[i];
                      return InputChip(
                        label: Text(v.name),
                        onPressed: () {
                          _searchCtrl.text = v.filter.searchQuery;
                          ctrl.applySavedView(v);
                        },
                        onDeleted: () => ctrl.deleteSavedView(v.id),
                      );
                    },
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<TrackerViewMode>(
                    showSelectedIcon: false,
                    segments: TrackerViewMode.values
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
              ),
              const Divider(height: 1),
              Expanded(
                child: state.records.isEmpty &&
                        state.viewMode != TrackerViewMode.kalender
                    ? _EmptyRecordsView(isFiltered: state.filter.isActive)
                    : switch (state.viewMode) {
                        TrackerViewMode.tabel => _TableView(
                          state: state,
                          ctrl: ctrl,
                        ),
                        TrackerViewMode.kartu => _CardView(
                          state: state,
                          ctrl: ctrl,
                        ),
                        TrackerViewMode.kalender => _buildCalendarView(
                          context,
                          state,
                          ctrl,
                        ),
                        TrackerViewMode.grafik => _buildChartView(
                          context,
                          state,
                          ctrl,
                        ),
                      },
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    TrackerRecordFormPage(trackerId: widget.trackerId),
              ),
            ),
            icon: const Icon(Icons.add),
            label: const Text('Catatan'),
          ),
        );
      },
    );
  }

  Widget _buildCalendarView(
    BuildContext context,
    TrackerDetailState state,
    TrackerDetailController ctrl,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final first = DateTime(_calendarMonth.year, _calendarMonth.month, 1);
    final leading = first.weekday - 1;
    final daysInMonth = DateTime(
      _calendarMonth.year,
      _calendarMonth.month + 1,
      0,
    ).day;
    final byDay = <String, List<TrackerRecord>>{};
    for (final r in state.records) {
      byDay.putIfAbsent(AppDateUtils.formatIsoDate(r.recordedAt), () => []).add(r);
    }
    final selectedList =
        byDay[AppDateUtils.formatIsoDate(_calendarSelected)] ?? const [];

    return Column(
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: () => setState(() {
                _calendarMonth = DateTime(
                  _calendarMonth.year,
                  _calendarMonth.month - 1,
                  1,
                );
              }),
            ),
            Expanded(
              child: Text(
                AppDateUtils.formatMonthYear(_calendarMonth),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: () => setState(() {
                _calendarMonth = DateTime(
                  _calendarMonth.year,
                  _calendarMonth.month + 1,
                  1,
                );
              }),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              for (var d = 1; d <= 7; d++)
                Expanded(
                  child: Text(
                    AppDateUtils.dayShortName(d),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1.1,
            ),
            itemCount: leading + daysInMonth,
            itemBuilder: (_, idx) {
              if (idx < leading) return const SizedBox.shrink();
              final day = idx - leading + 1;
              final date = DateTime(
                _calendarMonth.year,
                _calendarMonth.month,
                day,
              );
              final count = byDay[AppDateUtils.formatIsoDate(date)]?.length ?? 0;
              final isSelected = AppDateUtils.isSameDay(date, _calendarSelected);
              return InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: () => setState(() => _calendarSelected = date),
                child: Container(
                  margin: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? scheme.primaryContainer
                        : (count > 0 ? scheme.surfaceContainerHighest : null),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('$day'),
                      if (count > 0)
                        Text(
                          '$count',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(color: scheme.primary),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: selectedList.isEmpty
              ? Center(
                  child: Text(
                    'Tidak ada catatan pada ${AppDateUtils.formatDate(_calendarSelected)}.',
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
                  itemCount: selectedList.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (ctx, i) => _RecordTile(
                    tracker: state.tracker,
                    record: selectedList[i],
                    selected: state.selectedRecordIds.contains(selectedList[i].id),
                    ctrl: ctrl,
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildChartView(
    BuildContext context,
    TrackerDetailState state,
    TrackerDetailController ctrl,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final numericAgg = state.activeNumericAggregation;
    final optionAggs = state.aggregations
        .where(
          (a) =>
              a.fieldType.hasOptions && a.optionDistribution.isNotEmpty,
        )
        .toList();

    if (numericAgg == null && optionAggs.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Tambahkan kolom numerik atau pilihan untuk melihat grafik tren dan distribusi.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    final spots = <FlSpot>[];
    final labels = <String>[];
    if (numericAgg != null) {
      final grouped = <String, List<double>>{};
      final ordered = List<TrackerRecord>.from(state.records)
        ..sort((a, b) => a.recordedAt.compareTo(b.recordedAt));
      for (final r in ordered) {
        final v = r.values[numericAgg.fieldId]?.numberValue;
        if (v == null) continue;
        final key = switch (_chartGranularity) {
          'mingguan' => AppDateUtils.formatIsoDate(
            AppDateUtils.startOfWeekMonday(r.recordedAt),
          ),
          'bulanan' =>
            '${r.recordedAt.year}-${AppDateUtils.twoDigits(r.recordedAt.month)}',
          _ => AppDateUtils.formatIsoDate(r.recordedAt),
        };
        grouped.putIfAbsent(key, () => []).add(v);
      }
      var i = 0;
      for (final entry in grouped.entries) {
        final total = entry.value.fold<double>(0, (s, x) => s + x);
        spots.add(FlSpot(i.toDouble(), total));
        labels.add(entry.key.length >= 10 ? entry.key.substring(5) : entry.key);
        i++;
      }
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
      children: [
        if (numericAgg != null) ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  'Tren ${numericAgg.fieldLabel}',
                  style: textTheme.titleMedium,
                ),
              ),
              DropdownButton<String>(
                value: _chartGranularity,
                items: const [
                  DropdownMenuItem(value: 'harian', child: Text('Harian')),
                  DropdownMenuItem(value: 'mingguan', child: Text('Mingguan')),
                  DropdownMenuItem(value: 'bulanan', child: Text('Bulanan')),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _chartGranularity = v);
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 20, 20, 12),
              child: spots.isEmpty
                  ? const SizedBox(
                      height: 160,
                      child: Center(child: Text('Belum ada nilai numerik.')),
                    )
                  : SizedBox(
                      height: 220,
                      child: LineChart(
                        LineChartData(
                          gridData: const FlGridData(show: true),
                          borderData: FlBorderData(show: false),
                          titlesData: FlTitlesData(
                            topTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            rightTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                interval: (labels.length / 4)
                                    .clamp(1, 100)
                                    .toDouble(),
                                getTitlesWidget: (val, _) {
                                  final idx = val.round();
                                  if (idx < 0 || idx >= labels.length) {
                                    return const SizedBox.shrink();
                                  }
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Text(
                                      labels[idx],
                                      style: textTheme.labelSmall,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          lineBarsData: [
                            LineChartBarData(
                              spots: spots,
                              isCurved: true,
                              color: scheme.primary,
                              barWidth: 3,
                              dotData: const FlDotData(show: true),
                              belowBarData: BarAreaData(
                                show: true,
                                color: scheme.primary.withValues(alpha: 0.14),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 20),
        ],
        for (final optAgg in optionAggs) ...[
          Text(
            'Distribusi ${optAgg.fieldLabel}',
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  for (var i = 0;
                      i < optAgg.optionDistribution.entries.length;
                      i++) ...[
                    Builder(
                      builder: (_) {
                        final entry =
                            optAgg.optionDistribution.entries.elementAt(i);
                        final sum = optAgg.optionDistribution.values.fold<int>(
                          0,
                          (s, c) => s + c,
                        );
                        final ratio = sum == 0 ? 0.0 : entry.value / sum;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(entry.key),
                                  Text(
                                    '${entry.value} (${(ratio * 100).toStringAsFixed(0)}%)',
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              LinearProgressIndicator(
                                value: ratio,
                                minHeight: 8,
                                color: AppTheme.chartAccentAt(scheme, i),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ],
    );
  }

  void _showColumnsDialog(
    BuildContext context,
    TrackerDetailState state,
    TrackerDetailController ctrl,
  ) {
    final hidden = {...state.hiddenFieldIds};
    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Kolom yang Ditampilkan'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final f in state.tracker.fields)
                  CheckboxListTile(
                    value: !hidden.contains(f.id),
                    title: Text(f.label),
                    onChanged: (show) {
                      setLocal(() {
                        if (show == true) {
                          hidden.remove(f.id);
                        } else {
                          hidden.add(f.id);
                        }
                      });
                    },
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () {
                ctrl.setHiddenFields(hidden);
                Navigator.of(ctx).pop();
              },
              child: const Text('Terapkan'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showSaveViewDialog(
    BuildContext context,
    TrackerDetailController ctrl,
  ) async {
    final nameCtrl = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Simpan Tampilan'),
        content: TextField(
          controller: nameCtrl,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Nama Tampilan',
            hintText: 'Mis. Bulan Ini / Favorit',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(nameCtrl.text.trim()),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    if (name != null && name.isNotEmpty) {
      await ctrl.saveCurrentView(name);
    }
  }

  void _showFilterSheet(
    BuildContext context,
    TrackerDetailState state,
    TrackerDetailController ctrl,
  ) {
    var draft = state.filter;
    final minCtrl = TextEditingController(
      text: draft.minNumber?.toString() ?? '',
    );
    final maxCtrl = TextEditingController(
      text: draft.maxNumber?.toString() ?? '',
    );

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) {
          final filterField = state.tracker.fields
              .where((f) => f.id == draft.filterFieldId)
              .firstOrNull;
          return Padding(
            padding: EdgeInsets.fromLTRB(
              16,
              16,
              16,
              16 + MediaQuery.of(ctx).viewInsets.bottom,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Filter & Urutkan',
                          style: Theme.of(ctx).textTheme.titleLarge,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          _searchCtrl.clear();
                          ctrl.setFilter(const TrackerFilter());
                          Navigator.of(ctx).pop();
                        },
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Hanya Favorit'),
                    value: draft.favoritesOnly,
                    onChanged: (v) =>
                        setLocal(() => draft = draft.copyWith(favoritesOnly: v)),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () async {
                            final d = await showDatePicker(
                              context: ctx,
                              initialDate: draft.startDate ?? DateTime.now(),
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2100),
                            );
                            if (d != null) {
                              setLocal(() => draft = draft.copyWith(startDate: d));
                            }
                          },
                          child: Text(
                            draft.startDate == null
                                ? 'Dari Tanggal'
                                : AppDateUtils.formatDate(draft.startDate!),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () async {
                            final d = await showDatePicker(
                              context: ctx,
                              initialDate: draft.endDate ?? DateTime.now(),
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2100),
                            );
                            if (d != null) {
                              setLocal(() => draft = draft.copyWith(endDate: d));
                            }
                          },
                          child: Text(
                            draft.endDate == null
                                ? 'Sampai Tanggal'
                                : AppDateUtils.formatDate(draft.endDate!),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String?>(
                    initialValue: draft.filterFieldId,
                    decoration: const InputDecoration(labelText: 'Filter Kolom'),
                    items: [
                      const DropdownMenuItem<String?>(
                        value: null,
                        child: Text('Tidak ada'),
                      ),
                      for (final f in state.tracker.fields.where(
                        (f) => f.type.isNumeric || f.type.hasOptions,
                      ))
                        DropdownMenuItem<String?>(
                          value: f.id,
                          child: Text(f.label),
                        ),
                    ],
                    onChanged: (v) => setLocal(() {
                      draft = draft.copyWith(
                        filterFieldId: v,
                        clearFilterField: v == null,
                        clearOptionValue: true,
                        clearMinNumber: true,
                        clearMaxNumber: true,
                      );
                      minCtrl.clear();
                      maxCtrl.clear();
                    }),
                  ),
                  if (filterField != null && filterField.type.hasOptions) ...[
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String?>(
                      initialValue: draft.optionValue,
                      decoration: const InputDecoration(labelText: 'Pilih Opsi'),
                      items: [
                        const DropdownMenuItem<String?>(
                          value: null,
                          child: Text('Semua opsi'),
                        ),
                        for (final o in filterField.options)
                          DropdownMenuItem<String?>(value: o, child: Text(o)),
                      ],
                      onChanged: (v) => setLocal(
                        () => draft = draft.copyWith(
                          optionValue: v,
                          clearOptionValue: v == null,
                        ),
                      ),
                    ),
                  ],
                  if (filterField != null && filterField.type.isNumeric) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: minCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(labelText: 'Min'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: maxCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(labelText: 'Maks'),
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String?>(
                    initialValue: draft.sortFieldId,
                    decoration: const InputDecoration(labelText: 'Urutkan Menurut'),
                    items: [
                      const DropdownMenuItem<String?>(
                        value: null,
                        child: Text('Waktu Pencatatan'),
                      ),
                      for (final f in state.tracker.fields)
                        DropdownMenuItem<String?>(
                          value: f.id,
                          child: Text(f.label),
                        ),
                    ],
                    onChanged: (v) => setLocal(
                      () => draft = draft.copyWith(
                        sortFieldId: v,
                        clearSortField: v == null,
                      ),
                    ),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Urutan Naik (A–Z / Terlama)'),
                    value: draft.sortAscending,
                    onChanged: (v) =>
                        setLocal(() => draft = draft.copyWith(sortAscending: v)),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        final minVal = double.tryParse(
                          minCtrl.text.replaceAll(',', '.').trim(),
                        );
                        final maxVal = double.tryParse(
                          maxCtrl.text.replaceAll(',', '.').trim(),
                        );
                        ctrl.setFilter(
                          draft.copyWith(
                            minNumber: minVal,
                            clearMinNumber: minVal == null,
                            maxNumber: maxVal,
                            clearMaxNumber: maxVal == null,
                          ),
                        );
                        Navigator.of(ctx).pop();
                      },
                      child: const Text('Terapkan Filter'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _AggregationBanner extends StatelessWidget {
  const _AggregationBanner({required this.state, required this.ctrl});

  final TrackerDetailState state;
  final TrackerDetailController ctrl;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final numericAggs =
        state.aggregations.where((a) => a.fieldType.isNumeric).toList();
    final active = state.activeNumericAggregation;

    return Container(
      width: double.infinity,
      color: scheme.surfaceContainerLow,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (numericAggs.length > 1)
            DropdownButton<String>(
              isDense: true,
              underline: const SizedBox.shrink(),
              value: active?.fieldId,
              items: numericAggs
                  .map(
                    (a) => DropdownMenuItem(
                      value: a.fieldId,
                      child: Text(
                        'Ringkasan: ${a.fieldLabel}',
                        style: textTheme.labelLarge,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v != null) ctrl.selectAggregationField(v);
              },
            ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _AggChip(label: 'Catatan', value: '${state.totalCount}'),
                if (state.tracker.currentStreak > 0)
                  _AggChip(
                    label: 'Streak',
                    value: '${state.tracker.currentStreak} hr',
                  ),
                if (active != null) ...[
                  _AggChip(
                    label: 'Total',
                    value: _fmtAgg(active.sum, active.unit),
                  ),
                  _AggChip(
                    label: 'Rata-rata',
                    value: _fmtAgg(active.avg, active.unit),
                  ),
                  _AggChip(
                    label: 'Min',
                    value: _fmtAgg(active.min, active.unit),
                  ),
                  _AggChip(
                    label: 'Maks',
                    value: _fmtAgg(active.max, active.unit),
                  ),
                  _AggChip(
                    label: 'Terisi',
                    value: '${active.fillRatePercent.toStringAsFixed(0)}%',
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _fmtAgg(double? value, String? unit) {
    if (value == null) return '-';
    final text = AppDateUtils.formatNumber(value, decimals: 2);
    return unit == null || unit.isEmpty ? text : '$text $unit';
  }
}

class _AggChip extends StatelessWidget {
  const _AggChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: textTheme.labelSmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          Text(
            value,
            style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _TableView extends StatelessWidget {
  const _TableView({required this.state, required this.ctrl});

  final TrackerDetailState state;
  final TrackerDetailController ctrl;

  @override
  Widget build(BuildContext context) {
    final fields = state.visibleFields;
    return ListView(
      padding: const EdgeInsets.only(bottom: 96),
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            showCheckboxColumn: state.isSelectionMode,
            columns: [
              const DataColumn(label: Text('Tanggal')),
              for (final f in fields) DataColumn(label: Text(f.label)),
            ],
            rows: [
              for (final r in state.records)
                DataRow(
                  selected: state.selectedRecordIds.contains(r.id),
                  onSelectChanged: state.isSelectionMode
                      ? (_) => ctrl.toggleSelection(r.id)
                      : null,
                  onLongPress: () => ctrl.toggleSelection(r.id),
                  cells: [
                    DataCell(
                      Text(AppDateUtils.formatShortDate(r.recordedAt)),
                      onTap: () => _openEdit(context, state.tracker.id, r),
                    ),
                    for (final f in fields)
                      DataCell(
                        Text(r.values[f.id]?.displayText(f) ?? '-'),
                        onTap: () => _openEdit(context, state.tracker.id, r),
                      ),
                  ],
                ),
            ],
          ),
        ),
        if (state.hasMore)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: OutlinedButton(
                onPressed: state.isLoadingMore ? null : ctrl.loadMore,
                child: state.isLoadingMore
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Muat 50 baris berikutnya'),
              ),
            ),
          ),
      ],
    );
  }

  void _openEdit(BuildContext context, String trackerId, TrackerRecord record) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            TrackerRecordFormPage(trackerId: trackerId, existing: record),
      ),
    );
  }
}

class _CardView extends StatelessWidget {
  const _CardView({required this.state, required this.ctrl});

  final TrackerDetailState state;
  final TrackerDetailController ctrl;

  @override
  Widget build(BuildContext context) {
    final itemCount = state.records.length + (state.hasMore ? 1 : 0);
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
      itemCount: itemCount,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        if (index >= state.records.length) {
          return Center(
            child: OutlinedButton(
              onPressed: state.isLoadingMore ? null : ctrl.loadMore,
              child: const Text('Muat lebih banyak'),
            ),
          );
        }
        final record = state.records[index];
        return _RecordTile(
          tracker: state.tracker,
          record: record,
          selected: state.selectedRecordIds.contains(record.id),
          ctrl: ctrl,
        );
      },
    );
  }
}

class _RecordTile extends StatelessWidget {
  const _RecordTile({
    required this.tracker,
    required this.record,
    required this.selected,
    required this.ctrl,
  });

  final Tracker tracker;
  final TrackerRecord record;
  final bool selected;
  final TrackerDetailController ctrl;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      color: selected ? scheme.primaryContainer : null,
      child: InkWell(
        onLongPress: () => ctrl.toggleSelection(record.id),
        onTap: () {
          if (selected) {
            ctrl.toggleSelection(record.id);
          } else {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => TrackerRecordFormPage(
                  trackerId: tracker.id,
                  existing: record,
                ),
              ),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      record.summaryTitle,
                      style: textTheme.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Favorit',
                    icon: Icon(
                      record.isFavorite ? Icons.star : Icons.star_border,
                      color: record.isFavorite ? scheme.primary : null,
                    ),
                    onPressed: () => ctrl.toggleFavorite(record),
                  ),
                ],
              ),
              Text(
                AppDateUtils.formatDateTime(record.recordedAt),
                style: textTheme.labelSmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  for (final f in tracker.fields.take(4))
                    if (record.values[f.id] != null &&
                        !record.values[f.id]!.isEmptyFor(f.type))
                      Chip(
                        visualDensity: VisualDensity.compact,
                        label: Text(
                          '${f.label}: ${record.values[f.id]!.displayText(f)}',
                        ),
                      ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyRecordsView extends StatelessWidget {
  const _EmptyRecordsView({required this.isFiltered});

  final bool isFiltered;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isFiltered ? Icons.filter_alt_off_outlined : Icons.note_add_outlined,
              size: 52,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 12),
            Text(
              isFiltered
                  ? 'Tidak ada catatan yang cocok dengan filter'
                  : 'Belum ada catatan pada tracker ini',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              isFiltered
                  ? 'Ubah kata kunci pencarian atau reset filter untuk melihat semua catatan.'
                  : 'Tekan tombol "+ Catatan" untuk mulai mengisi data.',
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
}
