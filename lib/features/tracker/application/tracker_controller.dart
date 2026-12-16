import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/di/providers.dart';
import '../../../core/utils/csv_exporter.dart';
import '../../../core/utils/date_formatters.dart';
import '../../../core/utils/id_generator.dart';
import '../../goal/application/goal_controller.dart';
import '../../notification/application/notification_controller.dart';
import '../domain/tracker_models.dart';

class TrackerListState {
  const TrackerListState({required this.trackers, required this.trash});

  final List<Tracker> trackers;
  final List<Tracker> trash;
}

class TrackerListController extends AsyncNotifier<TrackerListState> {
  @override
  Future<TrackerListState> build() async => _load();

  Future<TrackerListState> _load() async {
    final repo = ref.read(trackerRepositoryProvider);
    final userId = ref.read(activeUserIdProvider);
    // NFR-SAFE-05: Hapus permanen tracker yang melewati masa pemulihan 30 hari.
    await repo.purgeExpiredTrash(userId: userId, now: DateTime.now());
    final results = await (
      repo.getAllActive(userId: userId),
      repo.getDeletedTrash(userId: userId),
    ).wait;
    return TrackerListState(trackers: results.$1, trash: results.$2);
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard(_load);
  }

  Future<String> saveSchema(Tracker tracker) async {
    await ref.read(trackerRepositoryProvider).saveSchema(tracker);
    await ref.read(notificationServiceProvider).scheduleForTracker(tracker);
    state = await AsyncValue.guard(_load);
    ref.invalidate(trackerDetailControllerProvider(tracker.id));
    return tracker.id;
  }

  Future<String> createFromTemplate(TrackerTemplate template) async {
    final userId = ref.read(activeUserIdProvider);
    final tracker = template.instantiate(userId: userId);
    return saveSchema(tracker);
  }

  Future<void> softDelete(String trackerId) async {
    await ref
        .read(trackerRepositoryProvider)
        .softDeleteTracker(trackerId, DateTime.now());
    await ref.read(notificationServiceProvider).cancelForTracker(trackerId);
    state = await AsyncValue.guard(_load);
  }

  Future<void> restore(String trackerId) async {
    final repo = ref.read(trackerRepositoryProvider);
    await repo.restoreTracker(trackerId);
    final restored = await repo.getById(trackerId);
    if (restored != null) {
      await ref.read(notificationServiceProvider).scheduleForTracker(restored);
    }
    state = await AsyncValue.guard(_load);
  }

  Future<void> permanentlyDelete(String trackerId) async {
    await ref.read(trackerRepositoryProvider).permanentlyDeleteTracker(trackerId);
    await ref.read(notificationServiceProvider).cancelForTracker(trackerId);
    state = await AsyncValue.guard(_load);
  }
}

final trackerListControllerProvider =
    AsyncNotifierProvider<TrackerListController, TrackerListState>(
      TrackerListController.new,
    );

class TrackerDetailState {
  const TrackerDetailState({
    required this.tracker,
    required this.records,
    required this.totalCount,
    required this.hasMore,
    required this.viewMode,
    required this.filter,
    required this.hiddenFieldIds,
    required this.aggregations,
    required this.savedViews,
    this.selectedRecordIds = const {},
    this.selectedAggregationFieldId,
    this.isLoadingMore = false,
  });

  final Tracker tracker;
  final List<TrackerRecord> records;
  final int totalCount;
  final bool hasMore;
  final TrackerViewMode viewMode;
  final TrackerFilter filter;
  final Set<String> hiddenFieldIds;
  final List<TrackerFieldAggregation> aggregations;
  final List<SavedTrackerView> savedViews;
  final Set<String> selectedRecordIds;
  final String? selectedAggregationFieldId;
  final bool isLoadingMore;

  bool get isSelectionMode => selectedRecordIds.isNotEmpty;

  List<TrackerField> get visibleFields =>
      tracker.fields.where((f) => !hiddenFieldIds.contains(f.id)).toList();

  TrackerFieldAggregation? get activeNumericAggregation {
    final numeric = aggregations.where((a) => a.fieldType.isNumeric).toList();
    if (numeric.isEmpty) return null;
    if (selectedAggregationFieldId != null) {
      final found = numeric
          .where((a) => a.fieldId == selectedAggregationFieldId)
          .firstOrNull;
      if (found != null) return found;
    }
    return numeric.first;
  }

  TrackerDetailState copyWith({
    Tracker? tracker,
    List<TrackerRecord>? records,
    int? totalCount,
    bool? hasMore,
    TrackerViewMode? viewMode,
    TrackerFilter? filter,
    Set<String>? hiddenFieldIds,
    List<TrackerFieldAggregation>? aggregations,
    List<SavedTrackerView>? savedViews,
    Set<String>? selectedRecordIds,
    String? selectedAggregationFieldId,
    bool? isLoadingMore,
  }) {
    return TrackerDetailState(
      tracker: tracker ?? this.tracker,
      records: records ?? this.records,
      totalCount: totalCount ?? this.totalCount,
      hasMore: hasMore ?? this.hasMore,
      viewMode: viewMode ?? this.viewMode,
      filter: filter ?? this.filter,
      hiddenFieldIds: hiddenFieldIds ?? this.hiddenFieldIds,
      aggregations: aggregations ?? this.aggregations,
      savedViews: savedViews ?? this.savedViews,
      selectedRecordIds: selectedRecordIds ?? this.selectedRecordIds,
      selectedAggregationFieldId:
          selectedAggregationFieldId ?? this.selectedAggregationFieldId,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class TrackerDetailController extends AsyncNotifier<TrackerDetailState> {
  TrackerDetailController(this.trackerId);

  final String trackerId;

  TrackerViewMode? _viewMode;
  TrackerFilter _filter = const TrackerFilter();
  Set<String> _hiddenFieldIds = {};
  String? _selectedAggFieldId;

  @override
  Future<TrackerDetailState> build() async => _load();

  Future<TrackerDetailState> _load() async {
    final repo = ref.read(trackerRepositoryProvider);
    final tracker = await repo.getById(trackerId);
    if (tracker == null) {
      throw StateError('Tracker tidak ditemukan.');
    }
    final viewMode = _viewMode ?? tracker.defaultView;
    _viewMode = viewMode;

    final results = await (
      repo.getRecords(
        trackerId: trackerId,
        fields: tracker.fields,
        filter: _filter,
        limit: AppConstants.pageSize,
        offset: 0,
      ),
      repo.countRecords(trackerId),
      repo.computeAggregations(trackerId: trackerId, fields: tracker.fields),
      repo.getSavedViews(trackerId),
    ).wait;

    final records = results.$1;
    final total = results.$2;

    return TrackerDetailState(
      tracker: tracker,
      records: records,
      totalCount: total,
      hasMore: records.length >= AppConstants.pageSize,
      viewMode: viewMode,
      filter: _filter,
      hiddenFieldIds: _hiddenFieldIds,
      aggregations: results.$3,
      savedViews: results.$4,
      selectedAggregationFieldId: _selectedAggFieldId,
    );
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard(_load);
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || current.isLoadingMore || !current.hasMore) return;
    state = AsyncData(current.copyWith(isLoadingMore: true));
    final repo = ref.read(trackerRepositoryProvider);
    final nextPage = await repo.getRecords(
      trackerId: trackerId,
      fields: current.tracker.fields,
      filter: current.filter,
      limit: AppConstants.pageSize,
      offset: current.records.length,
    );
    state = AsyncData(
      current.copyWith(
        records: [...current.records, ...nextPage],
        hasMore: nextPage.length >= AppConstants.pageSize,
        isLoadingMore: false,
      ),
    );
  }

  void setViewMode(TrackerViewMode mode) {
    _viewMode = mode;
    final current = state.value;
    if (current != null) {
      state = AsyncData(current.copyWith(viewMode: mode));
    }
  }

  Future<void> setFilter(TrackerFilter filter) async {
    _filter = filter;
    state = await AsyncValue.guard(_load);
  }

  Future<void> setSearchQuery(String query) async {
    _filter = _filter.copyWith(searchQuery: query);
    state = await AsyncValue.guard(_load);
  }

  void setHiddenFields(Set<String> hidden) {
    _hiddenFieldIds = hidden;
    final current = state.value;
    if (current != null) {
      state = AsyncData(current.copyWith(hiddenFieldIds: hidden));
    }
  }

  void selectAggregationField(String fieldId) {
    _selectedAggFieldId = fieldId;
    final current = state.value;
    if (current != null) {
      state = AsyncData(
        current.copyWith(selectedAggregationFieldId: fieldId),
      );
    }
  }

  void toggleSelection(String recordId) {
    final current = state.value;
    if (current == null) return;
    final next = {...current.selectedRecordIds};
    if (!next.add(recordId)) next.remove(recordId);
    state = AsyncData(current.copyWith(selectedRecordIds: next));
  }

  void clearSelection() {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(current.copyWith(selectedRecordIds: const {}));
  }

  Future<TrackerRecord?> getLatestRecord() async {
    final current = state.value;
    if (current == null) return null;
    return ref.read(trackerRepositoryProvider).getLatestRecord(
      trackerId: trackerId,
      fields: current.tracker.fields,
    );
  }

  Future<void> saveRecord(TrackerRecord record) async {
    final current = state.value;
    if (current == null) return;
    await ref.read(trackerRepositoryProvider).saveRecord(
      tracker: current.tracker,
      record: record,
    );
    state = await AsyncValue.guard(_load);
    ref.invalidate(trackerListControllerProvider);
    // Sinkronkan target yang sumber progresnya berasal dari tracker ini.
    ref.invalidate(goalControllerProvider);
  }

  Future<void> deleteRecords(List<String> ids) async {
    if (ids.isEmpty) return;
    await ref.read(trackerRepositoryProvider).deleteRecords(ids);
    state = await AsyncValue.guard(_load);
    ref.invalidate(trackerListControllerProvider);
    ref.invalidate(goalControllerProvider);
  }

  Future<void> toggleFavorite(TrackerRecord record) async {
    await ref
        .read(trackerRepositoryProvider)
        .toggleFavorite(record.id, !record.isFavorite);
    state = await AsyncValue.guard(_load);
  }

  Future<void> saveCurrentView(String name) async {
    final current = state.value;
    if (current == null || name.trim().isEmpty) return;
    final newView = SavedTrackerView(
      id: IdGenerator.uuidV4(),
      name: name.trim(),
      viewMode: current.viewMode,
      filter: current.filter,
      hiddenFieldIds: current.hiddenFieldIds.toList(),
    );
    final updated = [...current.savedViews, newView];
    await ref
        .read(trackerRepositoryProvider)
        .saveSavedViews(trackerId, updated);
    state = AsyncData(current.copyWith(savedViews: updated));
  }

  Future<void> applySavedView(SavedTrackerView view) async {
    _viewMode = view.viewMode;
    _filter = view.filter;
    _hiddenFieldIds = view.hiddenFieldIds.toSet();
    state = await AsyncValue.guard(_load);
  }

  Future<void> deleteSavedView(String viewId) async {
    final current = state.value;
    if (current == null) return;
    final updated = current.savedViews.where((v) => v.id != viewId).toList();
    await ref
        .read(trackerRepositoryProvider)
        .saveSavedViews(trackerId, updated);
    state = AsyncData(current.copyWith(savedViews: updated));
  }

  /// Ekspor record terpilih (atau seluruh record aktif) ke berkas CSV pada
  /// background isolate (`compute`) sesuai NFR-PERF-07 & FR-TRK-02.
  Future<File> exportCsvFile({Set<String>? onlyRecordIds}) async {
    final current = state.value;
    if (current == null) {
      throw StateError('Data tracker belum siap.');
    }
    final fields = current.tracker.fields;
    final allRecords = onlyRecordIds != null && onlyRecordIds.isNotEmpty
        ? current.records.where((r) => onlyRecordIds.contains(r.id)).toList()
        : await ref.read(trackerRepositoryProvider).getRecords(
              trackerId: trackerId,
              fields: fields,
              filter: current.filter,
              limit: 10000,
              offset: 0,
            );

    final rows = <List<String>>[
      ['Tanggal', ...fields.map((f) => f.label), 'Catatan'],
      for (final r in allRecords)
        [
          AppDateUtils.formatDateTime(r.recordedAt),
          for (final f in fields) r.values[f.id]?.displayText(f) ?? '',
          r.notes ?? '',
        ],
    ];
    final csv = await compute(encodeCsvRows, rows);
    final dir = await getTemporaryDirectory();
    final safeName = current.tracker.name
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_|_$'), '');
    final fileName =
        'lifeos_tracker_${safeName.isEmpty ? 'data' : safeName}_${AppDateUtils.formatIsoDate(DateTime.now())}.csv';
    final file = File(p.join(dir.path, fileName));
    await file.writeAsString(csv);
    return file;
  }
}

final trackerDetailControllerProvider = AsyncNotifierProvider.family<
  TrackerDetailController,
  TrackerDetailState,
  String
>(TrackerDetailController.new);
