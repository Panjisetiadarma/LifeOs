import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/database/app_database.dart' as db;
import '../../../core/error/failures.dart';
import '../domain/tracker_models.dart';

class TrackerRepositoryImpl implements TrackerRepository {
  TrackerRepositoryImpl(this._db);

  final db.AppDatabase _db;

  @override
  Future<void> save(Tracker entity) => saveSchema(entity);

  @override
  Future<List<Tracker>> getAllActive({required String userId}) async {
    final rows =
        await (_db.select(_db.trackers)
              ..where(
                (t) =>
                    t.userId.equals(userId) &
                    t.deletedAt.isNull() &
                    t.diarsipkan.equals(false),
              )
              ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
            .get();
    return _hydrateTrackers(rows);
  }

  @override
  Future<List<Tracker>> getDeletedTrash({required String userId}) async {
    final rows =
        await (_db.select(_db.trackers)
              ..where((t) => t.userId.equals(userId) & t.deletedAt.isNotNull())
              ..orderBy([(t) => OrderingTerm.desc(t.deletedAt)]))
            .get();
    return _hydrateTrackers(rows);
  }

  @override
  Future<int> purgeExpiredTrash({
    required String userId,
    required DateTime now,
  }) async {
    final cutoff = now
        .subtract(const Duration(days: AppConstants.trackerTrashRetentionDays))
        .toIso8601String();
    return (_db.delete(_db.trackers)
          ..where(
            (t) =>
                t.userId.equals(userId) &
                t.deletedAt.isNotNull() &
                t.deletedAt.isSmallerThanValue(cutoff),
          ))
        .go();
  }

  @override
  Future<Tracker?> getById(String id) async {
    final row = await (_db.select(_db.trackers)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    final hydrated = await _hydrateTrackers([row]);
    return hydrated.first;
  }

  @override
  Future<bool> fieldHasValues(String fieldId) async {
    final row = await _db
        .customSelect(
          '''
          SELECT 1 AS has_val
          FROM tracker_values tv
          INNER JOIN tracker_records tr ON tr.id = tv.record_id
          WHERE tv.field_id = ?
            AND tr.deleted_at IS NULL
          LIMIT 1
          ''',
          variables: [Variable.withString(fieldId)],
          readsFrom: {_db.trackerValues, _db.trackerRecords},
        )
        .getSingleOrNull();
    return row != null;
  }

  @override
  Future<void> saveSchema(Tracker tracker) async {
    final errors = TrackerValidator.validateSchema(tracker);
    if (errors.isNotEmpty) {
      throw ValidationFailure(errors.values.first, fieldErrors: errors);
    }

    final nowIso = DateTime.now().toIso8601String();
    await _db.transaction(() async {
      await _db
          .into(_db.trackers)
          .insertOnConflictUpdate(
            db.TrackersCompanion.insert(
              id: tracker.id,
              userId: tracker.userId,
              namaTracker: tracker.name.trim(),
              deskripsi: Value(
                tracker.description?.trim().isEmpty == true
                    ? null
                    : tracker.description?.trim(),
              ),
              ikon: Value(tracker.iconName),
              warna: Value(tracker.colorToken),
              satuan: Value(
                tracker.unit?.trim().isEmpty == true
                    ? null
                    : tracker.unit?.trim(),
              ),
              frekuensi: Value(tracker.frequency.code),
              jenisTampilan: Value(tracker.defaultView.code),
              dariTemplate: Value(tracker.fromTemplate),
              jamPengingat: Value(tracker.reminderTime),
              diarsipkan: Value(tracker.isArchived),
              createdAt: tracker.createdAt.toIso8601String(),
              updatedAt: nowIso,
              deletedAt: Value(tracker.deletedAt?.toIso8601String()),
            ),
          );

      final existingFields = await (_db.select(_db.trackerFields)
            ..where((f) => f.trackerId.equals(tracker.id)))
          .get();
      final incomingIds = tracker.fields.map((f) => f.id).toSet();
      final removedIds = existingFields
          .where((f) => !incomingIds.contains(f.id))
          .map((f) => f.id)
          .toList();
      if (removedIds.isNotEmpty) {
        await (_db.delete(_db.trackerFields)
              ..where((f) => f.id.isIn(removedIds)))
            .go();
      }

      for (var i = 0; i < tracker.fields.length; i++) {
        final field = tracker.fields[i];
        await _db
            .into(_db.trackerFields)
            .insertOnConflictUpdate(
              db.TrackerFieldsCompanion.insert(
                id: field.id,
                trackerId: tracker.id,
                label: field.label.trim(),
                tipeKolom: field.type.code,
                wajib: Value(field.isRequired),
                opsi: Value(
                  field.options.isEmpty ? null : jsonEncode(field.options),
                ),
                nilaiDefault: Value(
                  field.defaultValue?.trim().isEmpty == true
                      ? null
                      : field.defaultValue?.trim(),
                ),
                nilaiMinimum: Value(field.minValue),
                nilaiMaksimum: Value(field.maxValue),
                satuan: Value(
                  field.unit?.trim().isEmpty == true ? null : field.unit?.trim(),
                ),
                teksBantuan: Value(
                  field.helpText?.trim().isEmpty == true
                      ? null
                      : field.helpText?.trim(),
                ),
                pesanKesalahan: Value(
                  field.errorMessage?.trim().isEmpty == true
                      ? null
                      : field.errorMessage?.trim(),
                ),
                urutan: i,
                createdAt: nowIso,
                updatedAt: nowIso,
              ),
            );
      }
    });
  }

  @override
  Future<void> softDeleteTracker(String trackerId, DateTime now) async {
    final nowIso = now.toIso8601String();
    await (_db.update(_db.trackers)..where((t) => t.id.equals(trackerId))).write(
      db.TrackersCompanion(
        deletedAt: Value(nowIso),
        diarsipkan: const Value(true),
        updatedAt: Value(nowIso),
      ),
    );
  }

  @override
  Future<void> restoreTracker(String trackerId) async {
    await (_db.update(_db.trackers)..where((t) => t.id.equals(trackerId))).write(
      db.TrackersCompanion(
        deletedAt: const Value(null),
        diarsipkan: const Value(false),
        updatedAt: Value(DateTime.now().toIso8601String()),
      ),
    );
  }

  @override
  Future<void> permanentlyDeleteTracker(String trackerId) async {
    await _db.transaction(() async {
      await (_db.delete(_db.trackers)..where((t) => t.id.equals(trackerId)))
          .go();
      await _db.deleteSetting(
        '${AppConstants.settingTrackerSavedViewsPrefix}$trackerId',
      );
    });
  }

  @override
  Future<int> countRecords(String trackerId) async {
    final row = await _db
        .customSelect(
          '''
          SELECT COUNT(*) AS cnt
          FROM tracker_records
          WHERE tracker_id = ? AND deleted_at IS NULL
          ''',
          variables: [Variable.withString(trackerId)],
          readsFrom: {_db.trackerRecords},
        )
        .getSingle();
    return row.read<int?>('cnt') ?? 0;
  }

  @override
  Future<List<TrackerRecord>> getRecords({
    required String trackerId,
    required List<TrackerField> fields,
    TrackerFilter filter = const TrackerFilter(),
    int limit = 50,
    int offset = 0,
  }) async {
    final whereClauses = <String>[
      'tr.tracker_id = ?',
      'tr.deleted_at IS NULL',
    ];
    final variables = <Variable<Object>>[Variable.withString(trackerId)];

    if (filter.favoritesOnly) {
      whereClauses.add('tr.favorit = 1');
    }
    if (filter.startDate != null) {
      whereClauses.add('tr.waktu >= ?');
      variables.add(Variable.withString(filter.startDate!.toIso8601String()));
    }
    if (filter.endDate != null) {
      final inclusiveEnd = DateTime(
        filter.endDate!.year,
        filter.endDate!.month,
        filter.endDate!.day,
        23,
        59,
        59,
        999,
      );
      whereClauses.add('tr.waktu <= ?');
      variables.add(Variable.withString(inclusiveEnd.toIso8601String()));
    }
    final q = filter.searchQuery.trim().toLowerCase();
    if (q.isNotEmpty) {
      final pattern = '%$q%';
      whereClauses.add('''
        (
          LOWER(tr.judul_ringkas) LIKE ?
          OR LOWER(COALESCE(tr.catatan, '')) LIKE ?
          OR EXISTS (
            SELECT 1 FROM tracker_values tv_s
            WHERE tv_s.record_id = tr.id
              AND (
                LOWER(COALESCE(tv_s.nilai_teks, '')) LIKE ?
                OR LOWER(COALESCE(tv_s.nilai_json, '')) LIKE ?
              )
          )
        )
      ''');
      variables.addAll([
        Variable.withString(pattern),
        Variable.withString(pattern),
        Variable.withString(pattern),
        Variable.withString(pattern),
      ]);
    }
    if (filter.filterFieldId != null && filter.filterFieldId!.isNotEmpty) {
      final fid = filter.filterFieldId!;
      if (filter.optionValue != null && filter.optionValue!.isNotEmpty) {
        whereClauses.add('''
          EXISTS (
            SELECT 1 FROM tracker_values tv_o
            WHERE tv_o.record_id = tr.id
              AND tv_o.field_id = ?
              AND (tv_o.nilai_teks = ? OR tv_o.nilai_json LIKE ?)
          )
        ''');
        variables.addAll([
          Variable.withString(fid),
          Variable.withString(filter.optionValue!),
          Variable.withString('%"${filter.optionValue!}"%'),
        ]);
      }
      if (filter.minNumber != null) {
        whereClauses.add('''
          EXISTS (
            SELECT 1 FROM tracker_values tv_min
            WHERE tv_min.record_id = tr.id
              AND tv_min.field_id = ?
              AND tv_min.nilai_angka >= ?
          )
        ''');
        variables.addAll([
          Variable.withString(fid),
          Variable.withReal(filter.minNumber!),
        ]);
      }
      if (filter.maxNumber != null) {
        whereClauses.add('''
          EXISTS (
            SELECT 1 FROM tracker_values tv_max
            WHERE tv_max.record_id = tr.id
              AND tv_max.field_id = ?
              AND tv_max.nilai_angka <= ?
          )
        ''');
        variables.addAll([
          Variable.withString(fid),
          Variable.withReal(filter.maxNumber!),
        ]);
      }
    }

    final direction = filter.sortAscending ? 'ASC' : 'DESC';
    String orderBy = 'tr.waktu $direction, tr.created_at $direction';
    String joinClause = '';

    if (filter.sortFieldId != null) {
      final sortField = fields.where((f) => f.id == filter.sortFieldId).firstOrNull;
      if (sortField != null) {
        joinClause =
            'LEFT JOIN tracker_values tv_sort ON tv_sort.record_id = tr.id AND tv_sort.field_id = ?';
        variables.insert(0, Variable.withString(sortField.id));
        final col = switch (sortField.type.slot) {
          EavStorageSlot.number => 'tv_sort.nilai_angka',
          EavStorageSlot.date => 'tv_sort.nilai_tanggal',
          EavStorageSlot.boolean => 'tv_sort.nilai_bool',
          EavStorageSlot.text || EavStorageSlot.json => 'LOWER(tv_sort.nilai_teks)',
          EavStorageSlot.file => 'tv_sort.nilai_berkas',
        };
        orderBy = '$col IS NULL, $col $direction, tr.waktu DESC';
      }
    }

    variables.addAll([Variable.withInt(limit), Variable.withInt(offset)]);

    final sql = '''
      SELECT tr.*
      FROM tracker_records tr
      $joinClause
      WHERE ${whereClauses.join(' AND ')}
      ORDER BY $orderBy
      LIMIT ? OFFSET ?
    ''';

    final rows = await _db
        .customSelect(
          sql,
          variables: variables,
          readsFrom: {_db.trackerRecords, _db.trackerValues},
        )
        .get();

    if (rows.isEmpty) return [];
    final recordIds = rows.map((r) => r.read<String>('id')).toList();
    final valueRows = await (_db.select(_db.trackerValues)
          ..where((v) => v.recordId.isIn(recordIds)))
        .get();

    final valuesByRecord = <String, Map<String, TrackerValue>>{};
    for (final v in valueRows) {
      valuesByRecord.putIfAbsent(v.recordId, () => {})[v.fieldId] =
          _mapValueRow(v);
    }

    return rows.map((r) {
      final id = r.read<String>('id');
      return TrackerRecord(
        id: id,
        trackerId: r.read<String>('tracker_id'),
        recordedAt: DateTime.parse(r.read<String>('waktu')),
        summaryTitle: r.read<String>('judul_ringkas'),
        notes: r.read<String?>('catatan'),
        isFavorite: (r.read<int?>('favorit') ?? 0) == 1,
        createdAt: DateTime.parse(r.read<String>('created_at')),
        updatedAt: DateTime.parse(r.read<String>('updated_at')),
        deletedAt: r.read<String?>('deleted_at') != null
            ? DateTime.tryParse(r.read<String>('deleted_at'))
            : null,
        values: valuesByRecord[id] ?? const {},
      );
    }).toList();
  }

  @override
  Future<TrackerRecord?> getLatestRecord({
    required String trackerId,
    required List<TrackerField> fields,
  }) async {
    final list = await getRecords(
      trackerId: trackerId,
      fields: fields,
      limit: 1,
      offset: 0,
    );
    return list.firstOrNull;
  }

  @override
  Future<void> saveRecord({
    required Tracker tracker,
    required TrackerRecord record,
  }) async {
    // NFR-SAFE-09: Validasi ulang nilai EAV di lapisan repository/data.
    final errors = TrackerValidator.validateRecord(
      fields: tracker.fields,
      values: record.values,
    );
    if (errors.isNotEmpty) {
      throw ValidationFailure(errors.values.first, fieldErrors: errors);
    }

    final summary = TrackerValidator.buildSummaryTitle(
      tracker.fields,
      record.values,
      record.recordedAt,
    );
    final nowIso = DateTime.now().toIso8601String();
    final fieldsById = {for (final f in tracker.fields) f.id: f};

    await _db.transaction(() async {
      await _db
          .into(_db.trackerRecords)
          .insertOnConflictUpdate(
            db.TrackerRecordsCompanion.insert(
              id: record.id,
              trackerId: tracker.id,
              waktu: record.recordedAt.toIso8601String(),
              judulRingkas: summary,
              catatan: Value(
                record.notes?.trim().isEmpty == true
                    ? null
                    : record.notes?.trim(),
              ),
              favorit: Value(record.isFavorite),
              createdAt: record.createdAt.toIso8601String(),
              updatedAt: nowIso,
            ),
          );

      await (_db.delete(_db.trackerValues)
            ..where((v) => v.recordId.equals(record.id)))
          .go();

      final companions = <db.TrackerValuesCompanion>[];
      for (final entry in record.values.entries) {
        final field = fieldsById[entry.key];
        if (field == null) continue;
        final val = entry.value;
        if (val.isEmptyFor(field.type)) continue;
        companions.add(
          db.TrackerValuesCompanion.insert(
            id: val.id,
            recordId: record.id,
            fieldId: field.id,
            nilaiTeks: Value(
              field.type.slot == EavStorageSlot.text
                  ? val.textValue
                  : (field.type.slot == EavStorageSlot.json
                      ? val.multiValues?.join(', ')
                      : null),
            ),
            nilaiAngka: Value(
              field.type.slot == EavStorageSlot.number ? val.numberValue : null,
            ),
            nilaiTanggal: Value(
              field.type.slot == EavStorageSlot.date
                  ? val.dateValue?.toIso8601String()
                  : null,
            ),
            nilaiBerkas: Value(
              field.type.slot == EavStorageSlot.file ? val.fileValue : null,
            ),
            nilaiBool: Value(
              field.type.slot == EavStorageSlot.boolean ? val.boolValue : null,
            ),
            nilaiJson: Value(
              field.type.slot == EavStorageSlot.json && val.multiValues != null
                  ? jsonEncode(val.multiValues)
                  : null,
            ),
          ),
        );
      }

      if (companions.isNotEmpty) {
        await _db.batch((batch) {
          batch.insertAll(_db.trackerValues, companions);
        });
      }

      await (_db.update(_db.trackers)..where((t) => t.id.equals(tracker.id)))
          .write(db.TrackersCompanion(updatedAt: Value(nowIso)));
    });
  }

  @override
  Future<void> deleteRecords(List<String> recordIds) async {
    if (recordIds.isEmpty) return;
    final nowIso = DateTime.now().toIso8601String();
    await _db.transaction(() async {
      await (_db.update(_db.trackerRecords)
            ..where((r) => r.id.isIn(recordIds)))
          .write(
            db.TrackerRecordsCompanion(
              deletedAt: Value(nowIso),
              updatedAt: Value(nowIso),
            ),
          );
    });
  }

  @override
  Future<void> toggleFavorite(String recordId, bool isFavorite) async {
    await (_db.update(_db.trackerRecords)..where((r) => r.id.equals(recordId)))
        .write(
          db.TrackerRecordsCompanion(
            favorit: Value(isFavorite),
            updatedAt: Value(DateTime.now().toIso8601String()),
          ),
        );
  }

  @override
  Future<double?> aggregate(String fieldId, AggregationOp op) async {
    final fn = switch (op) {
      AggregationOp.count => 'COUNT(tv.nilai_angka)',
      AggregationOp.sum => 'SUM(tv.nilai_angka)',
      AggregationOp.avg => 'AVG(tv.nilai_angka)',
      AggregationOp.min => 'MIN(tv.nilai_angka)',
      AggregationOp.max => 'MAX(tv.nilai_angka)',
    };
    final row = await _db
        .customSelect(
          '''
          SELECT $fn AS res
          FROM tracker_values tv
          INNER JOIN tracker_records tr ON tr.id = tv.record_id
          WHERE tv.field_id = ?
            AND tr.deleted_at IS NULL
            AND tv.nilai_angka IS NOT NULL
          ''',
          variables: [Variable.withString(fieldId)],
          readsFrom: {_db.trackerValues, _db.trackerRecords},
        )
        .getSingle();
    return (row.data['res'] as num?)?.toDouble();
  }

  @override
  Future<List<TrackerFieldAggregation>> computeAggregations({
    required String trackerId,
    required List<TrackerField> fields,
  }) async {
    final total = await countRecords(trackerId);
    final aggRows = await _db
        .customSelect(
          '''
          SELECT tv.field_id AS fid,
                 COUNT(*) AS filled_cnt,
                 SUM(tv.nilai_angka) AS sum_val,
                 AVG(tv.nilai_angka) AS avg_val,
                 MIN(tv.nilai_angka) AS min_val,
                 MAX(tv.nilai_angka) AS max_val
          FROM tracker_values tv
          INNER JOIN tracker_records tr ON tr.id = tv.record_id
          WHERE tr.tracker_id = ? AND tr.deleted_at IS NULL
          GROUP BY tv.field_id
          ''',
          variables: [Variable.withString(trackerId)],
          readsFrom: {_db.trackerValues, _db.trackerRecords},
        )
        .get();

    final statsByField = {
      for (final r in aggRows) r.read<String>('fid'): r,
    };

    final results = <TrackerFieldAggregation>[];
    for (final field in fields) {
      final r = statsByField[field.id];
      final distribution = <String, int>{};

      if (field.type == TrackerFieldType.pilihanTunggal) {
        final distRows = await _db
            .customSelect(
              '''
              SELECT tv.nilai_teks AS opt, COUNT(*) AS cnt
              FROM tracker_values tv
              INNER JOIN tracker_records tr ON tr.id = tv.record_id
              WHERE tr.tracker_id = ?
                AND tr.deleted_at IS NULL
                AND tv.field_id = ?
                AND tv.nilai_teks IS NOT NULL
                AND tv.nilai_teks != ''
              GROUP BY tv.nilai_teks
              ORDER BY cnt DESC
              ''',
              variables: [
                Variable.withString(trackerId),
                Variable.withString(field.id),
              ],
              readsFrom: {_db.trackerValues, _db.trackerRecords},
            )
            .get();
        for (final dr in distRows) {
          distribution[dr.read<String>('opt')] = dr.read<int>('cnt');
        }
      } else if (field.type == TrackerFieldType.pilihanGanda) {
        final distRows = await _db
            .customSelect(
              '''
              SELECT tv.nilai_json AS raw_json
              FROM tracker_values tv
              INNER JOIN tracker_records tr ON tr.id = tv.record_id
              WHERE tr.tracker_id = ?
                AND tr.deleted_at IS NULL
                AND tv.field_id = ?
                AND tv.nilai_json IS NOT NULL
              ''',
              variables: [
                Variable.withString(trackerId),
                Variable.withString(field.id),
              ],
              readsFrom: {_db.trackerValues, _db.trackerRecords},
            )
            .get();
        for (final dr in distRows) {
          try {
            final items = jsonDecode(dr.read<String>('raw_json')) as List<dynamic>;
            for (final item in items) {
              final key = item.toString();
              distribution[key] = (distribution[key] ?? 0) + 1;
            }
          } catch (_) {}
        }
      }

      results.add(
        TrackerFieldAggregation(
          fieldId: field.id,
          fieldLabel: field.label,
          fieldType: field.type,
          unit: field.unit,
          totalRecords: total,
          filledCount: r?.read<int?>('filled_cnt') ?? 0,
          sum: (r?.data['sum_val'] as num?)?.toDouble(),
          avg: (r?.data['avg_val'] as num?)?.toDouble(),
          min: (r?.data['min_val'] as num?)?.toDouble(),
          max: (r?.data['max_val'] as num?)?.toDouble(),
          optionDistribution: distribution,
        ),
      );
    }
    return results;
  }

  @override
  Future<List<SavedTrackerView>> getSavedViews(String trackerId) async {
    final raw = await _db.readSetting(
      '${AppConstants.settingTrackerSavedViewsPrefix}$trackerId',
    );
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((e) => SavedTrackerView.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return const [];
    }
  }

  @override
  Future<void> saveSavedViews(
    String trackerId,
    List<SavedTrackerView> views,
  ) async {
    await _db.writeSetting(
      '${AppConstants.settingTrackerSavedViewsPrefix}$trackerId',
      jsonEncode(views.map((v) => v.toJson()).toList()),
    );
  }

  Future<List<Tracker>> _hydrateTrackers(List<db.Tracker> rows) async {
    if (rows.isEmpty) return const [];
    final ids = rows.map((r) => r.id).toList();

    final fieldRows =
        await (_db.select(_db.trackerFields)
              ..where((f) => f.trackerId.isIn(ids))
              ..orderBy([(f) => OrderingTerm.asc(f.urutan)]))
            .get();
    final fieldsByTracker = <String, List<TrackerField>>{};
    for (final f in fieldRows) {
      fieldsByTracker.putIfAbsent(f.trackerId, () => []).add(_mapFieldRow(f));
    }

    final placeholders = List.filled(ids.length, '?').join(',');
    final countRows = await _db
        .customSelect(
          '''
          SELECT tracker_id AS tid, COUNT(*) AS cnt, MAX(waktu) AS last_at
          FROM tracker_records
          WHERE tracker_id IN ($placeholders) AND deleted_at IS NULL
          GROUP BY tracker_id
          ''',
          variables: ids.map(Variable.withString).toList(),
          readsFrom: {_db.trackerRecords},
        )
        .get();
    final metaByTracker = {for (final r in countRows) r.read<String>('tid'): r};

    final today = DateTime.now();
    final normalizedToday = DateTime(today.year, today.month, today.day);
    final results = <Tracker>[];

    for (final r in rows) {
      final meta = metaByTracker[r.id];
      final streak = await _calculateStreak(r.id, normalizedToday);
      final lastRaw = meta?.read<String?>('last_at');
      results.add(
        Tracker(
          id: r.id,
          userId: r.userId,
          name: r.namaTracker,
          description: r.deskripsi,
          iconName: r.ikon,
          colorToken: r.warna,
          unit: r.satuan,
          frequency: TrackerFrequency.fromCode(r.frekuensi),
          defaultView: TrackerViewMode.fromCode(r.jenisTampilan),
          fromTemplate: r.dariTemplate,
          reminderTime: r.jamPengingat,
          isArchived: r.diarsipkan,
          deletedAt:
              r.deletedAt != null ? DateTime.tryParse(r.deletedAt!) : null,
          createdAt: DateTime.parse(r.createdAt),
          updatedAt: DateTime.parse(r.updatedAt),
          fields: fieldsByTracker[r.id] ?? const [],
          recordCount: meta?.read<int?>('cnt') ?? 0,
          lastRecordAt: lastRaw != null ? DateTime.tryParse(lastRaw) : null,
          currentStreak: streak,
        ),
      );
    }
    return results;
  }

  Future<int> _calculateStreak(String trackerId, DateTime today) async {
    final rows = await _db
        .customSelect(
          '''
          SELECT DISTINCT substr(waktu, 1, 10) AS day_iso
          FROM tracker_records
          WHERE tracker_id = ? AND deleted_at IS NULL
          ORDER BY day_iso DESC
          LIMIT 400
          ''',
          variables: [Variable.withString(trackerId)],
          readsFrom: {_db.trackerRecords},
        )
        .get();
    if (rows.isEmpty) return 0;
    final dates = <DateTime>{};
    for (final r in rows) {
      final dt = DateTime.tryParse(r.read<String>('day_iso'));
      if (dt != null) dates.add(DateTime(dt.year, dt.month, dt.day));
    }
    final yesterday = today.subtract(const Duration(days: 1));
    DateTime? cursor;
    if (dates.contains(today)) {
      cursor = today;
    } else if (dates.contains(yesterday)) {
      cursor = yesterday;
    }
    var streak = 0;
    while (cursor != null && dates.contains(cursor)) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  TrackerField _mapFieldRow(db.TrackerField f) {
    var options = <String>[];
    if (f.opsi != null && f.opsi!.isNotEmpty) {
      try {
        final decoded = jsonDecode(f.opsi!) as List<dynamic>;
        options = decoded.map((e) => e.toString()).toList();
      } catch (_) {}
    }
    return TrackerField(
      id: f.id,
      trackerId: f.trackerId,
      label: f.label,
      type: TrackerFieldType.fromCode(f.tipeKolom),
      isRequired: f.wajib,
      defaultValue: f.nilaiDefault,
      options: options,
      minValue: f.nilaiMinimum,
      maxValue: f.nilaiMaksimum,
      unit: f.satuan,
      helpText: f.teksBantuan,
      errorMessage: f.pesanKesalahan,
      sortOrder: f.urutan,
    );
  }

  TrackerValue _mapValueRow(db.TrackerValue v) {
    List<String>? multi;
    if (v.nilaiJson != null && v.nilaiJson!.isNotEmpty) {
      try {
        multi = (jsonDecode(v.nilaiJson!) as List<dynamic>)
            .map((e) => e.toString())
            .toList();
      } catch (_) {}
    }
    return TrackerValue(
      id: v.id,
      recordId: v.recordId,
      fieldId: v.fieldId,
      textValue: v.nilaiTeks,
      numberValue: v.nilaiAngka,
      dateValue:
          v.nilaiTanggal != null ? DateTime.tryParse(v.nilaiTanggal!) : null,
      fileValue: v.nilaiBerkas,
      boolValue: v.nilaiBool,
      multiValues: multi,
    );
  }
}
