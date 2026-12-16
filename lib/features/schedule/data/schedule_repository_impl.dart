import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart' as db;
import '../../../core/error/failures.dart';
import '../domain/schedule_models.dart';

class ScheduleRepositoryImpl implements ScheduleRepository {
  ScheduleRepositoryImpl(this._db);

  final db.AppDatabase _db;

  @override
  Future<List<Schedule>> getInRange({
    required String userId,
    required DateTime start,
    required DateTime end,
  }) async {
    final startIso = start.toIso8601String();
    final endIso = end.toIso8601String();
    final rows =
        await (_db.select(_db.schedules)
              ..where(
                (t) =>
                    t.userId.equals(userId) &
                    t.deletedAt.isNull() &
                    t.mulai.isBiggerOrEqualValue(startIso) &
                    t.mulai.isSmallerThanValue(endIso),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.mulai)]))
            .get();
    return rows.map(_mapRow).toList();
  }

  @override
  Future<Schedule?> getById(String id) async {
    final row = await (_db.select(_db.schedules)
          ..where((t) => t.id.equals(id) & t.deletedAt.isNull()))
        .getSingleOrNull();
    return row == null ? null : _mapRow(row);
  }

  @override
  Future<List<Schedule>> getBySeriesId(String seriesId) async {
    final rows =
        await (_db.select(_db.schedules)
              ..where(
                (t) => t.idRangkaian.equals(seriesId) & t.deletedAt.isNull(),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.mulai)]))
            .get();
    return rows.map(_mapRow).toList();
  }

  @override
  Future<void> saveOccurrences(List<Schedule> occurrences) async {
    if (occurrences.isEmpty) return;
    for (final item in occurrences) {
      _assertValid(item);
    }
    await _db.transaction(() async {
      await _db.batch((batch) {
        batch.insertAllOnConflictUpdate(
          _db.schedules,
          occurrences.map(_toCompanion).toList(),
        );
      });
    });
  }

  @override
  Future<void> updateSingle(Schedule schedule) async {
    _assertValid(schedule);
    await _db.into(_db.schedules).insertOnConflictUpdate(_toCompanion(schedule));
  }

  @override
  Future<void> replaceSeries(String seriesId, List<Schedule> occurrences) async {
    for (final item in occurrences) {
      _assertValid(item);
    }
    final nowIso = DateTime.now().toIso8601String();
    await _db.transaction(() async {
      await (_db.update(_db.schedules)
            ..where(
              (t) => t.idRangkaian.equals(seriesId) & t.deletedAt.isNull(),
            ))
          .write(
            db.SchedulesCompanion(
              deletedAt: Value(nowIso),
              updatedAt: Value(nowIso),
            ),
          );
      if (occurrences.isNotEmpty) {
        await _db.batch((batch) {
          batch.insertAllOnConflictUpdate(
            _db.schedules,
            occurrences.map(_toCompanion).toList(),
          );
        });
      }
    });
  }

  @override
  Future<void> updateStatus(String id, ScheduleStatus status) async {
    await (_db.update(_db.schedules)..where((t) => t.id.equals(id))).write(
      db.SchedulesCompanion(
        status: Value(status.code),
        updatedAt: Value(DateTime.now().toIso8601String()),
      ),
    );
  }

  @override
  Future<List<String>> softDeleteSingle(String id) async {
    final nowIso = DateTime.now().toIso8601String();
    await (_db.update(_db.schedules)..where((t) => t.id.equals(id))).write(
      db.SchedulesCompanion(
        deletedAt: Value(nowIso),
        updatedAt: Value(nowIso),
      ),
    );
    return [id];
  }

  @override
  Future<List<String>> softDeleteSeries(String seriesId) async {
    final existing = await getBySeriesId(seriesId);
    final ids = existing.map((e) => e.id).toList();
    final nowIso = DateTime.now().toIso8601String();
    await _db.transaction(() async {
      await (_db.update(_db.schedules)
            ..where(
              (t) => t.idRangkaian.equals(seriesId) & t.deletedAt.isNull(),
            ))
          .write(
            db.SchedulesCompanion(
              deletedAt: Value(nowIso),
              updatedAt: Value(nowIso),
            ),
          );
    });
    return ids;
  }

  @override
  Future<void> markPastDueAsMissed(String userId, DateTime now) async {
    final nowIso = now.toIso8601String();
    await (_db.update(_db.schedules)
          ..where(
            (t) =>
                t.userId.equals(userId) &
                t.deletedAt.isNull() &
                t.status.equals(ScheduleStatus.aktif.code) &
                t.selesai.isSmallerThanValue(nowIso),
          ))
        .write(
          db.SchedulesCompanion(
            status: Value(ScheduleStatus.terlewat.code),
            updatedAt: Value(nowIso),
          ),
        );
  }

  @override
  Future<List<ScheduleDurationStat>> getDurationStats({
    required String userId,
    required DateTime start,
    required DateTime end,
  }) async {
    final rows = await _db
        .customSelect(
          '''
          SELECT kategori_jadwal AS cat,
                 SUM(durasi_menit) AS total_min,
                 COUNT(*) AS cnt
          FROM schedules
          WHERE user_id = ?
            AND deleted_at IS NULL
            AND status != ?
            AND mulai >= ?
            AND mulai < ?
          GROUP BY kategori_jadwal
          ORDER BY total_min DESC
          ''',
          variables: [
            Variable.withString(userId),
            Variable.withString(ScheduleStatus.dibatalkan.code),
            Variable.withString(start.toIso8601String()),
            Variable.withString(end.toIso8601String()),
          ],
          readsFrom: {_db.schedules},
        )
        .get();

    return rows
        .map(
          (r) => ScheduleDurationStat(
            category: ScheduleCategory.fromCode(r.read<String>('cat')),
            totalMinutes: r.read<int?>('total_min') ?? 0,
            count: r.read<int?>('cnt') ?? 0,
          ),
        )
        .toList();
  }

  void _assertValid(Schedule schedule) {
    final errors = ScheduleValidator.validate(schedule);
    if (errors.isNotEmpty) {
      throw ValidationFailure(errors.values.first, fieldErrors: errors);
    }
  }

  db.SchedulesCompanion _toCompanion(Schedule s) {
    return db.SchedulesCompanion.insert(
      id: s.id,
      userId: s.userId,
      judul: s.title.trim(),
      kategoriJadwal: Value(s.category.code),
      mulai: s.startTime.toIso8601String(),
      selesai: s.endTime.toIso8601String(),
      durasiMenit: Value(s.durationMinutes),
      lokasi: Value(s.location?.trim().isEmpty == true ? null : s.location?.trim()),
      catatan: Value(s.notes?.trim().isEmpty == true ? null : s.notes?.trim()),
      prioritas: Value(s.priority.code),
      polaUlang: Value(s.recurrence.code),
      hariUlang: Value(
        s.recurrenceDays.isEmpty ? null : s.recurrenceDays.join(','),
      ),
      sampaiTanggal: Value(s.repeatUntil?.toIso8601String()),
      pengingatMenit: Value(s.reminderMinutes),
      status: Value(s.status.code),
      idRangkaian: Value(s.seriesId),
      createdAt: s.createdAt.toIso8601String(),
      updatedAt: s.updatedAt.toIso8601String(),
      deletedAt: Value(s.deletedAt?.toIso8601String()),
    );
  }

  Schedule _mapRow(db.Schedule r) {
    final days = (r.hariUlang ?? '')
        .split(',')
        .map((e) => int.tryParse(e.trim()))
        .whereType<int>()
        .toList();
    return Schedule(
      id: r.id,
      userId: r.userId,
      title: r.judul,
      category: ScheduleCategory.fromCode(r.kategoriJadwal),
      startTime: DateTime.parse(r.mulai),
      endTime: DateTime.parse(r.selesai),
      durationMinutes: r.durasiMenit,
      location: r.lokasi,
      notes: r.catatan,
      priority: SchedulePriority.fromCode(r.prioritas),
      recurrence: RecurrencePattern.fromCode(r.polaUlang),
      recurrenceDays: days,
      repeatUntil:
          r.sampaiTanggal != null ? DateTime.tryParse(r.sampaiTanggal!) : null,
      reminderMinutes: r.pengingatMenit,
      status: ScheduleStatus.fromCode(r.status),
      seriesId: r.idRangkaian,
      createdAt: DateTime.parse(r.createdAt),
      updatedAt: DateTime.parse(r.updatedAt),
      deletedAt: r.deletedAt != null ? DateTime.tryParse(r.deletedAt!) : null,
    );
  }
}
