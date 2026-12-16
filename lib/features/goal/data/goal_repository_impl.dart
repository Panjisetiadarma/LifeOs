import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart' as db;
import '../../../core/error/failures.dart';
import '../domain/goal_models.dart';

class GoalRepositoryImpl implements GoalRepository {
  GoalRepositoryImpl(this._db);

  final db.AppDatabase _db;

  @override
  Future<List<Goal>> getAll({
    required String userId,
    GoalStatus? status,
  }) async {
    final query = _db.select(_db.goals)
      ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
      ..orderBy([
        (t) => OrderingTerm.asc(t.tenggat, nulls: NullsOrder.last),
        (t) => OrderingTerm.desc(t.updatedAt),
      ]);
    if (status != null) {
      query.where((t) => t.status.equals(status.code));
    }
    final rows = await query.get();
    return rows.map(_mapRow).toList();
  }

  @override
  Future<Goal?> getById(String id) async {
    final row = await (_db.select(_db.goals)
          ..where((t) => t.id.equals(id) & t.deletedAt.isNull()))
        .getSingleOrNull();
    return row == null ? null : _mapRow(row);
  }

  @override
  Future<void> save(Goal goal) async {
    _assertValid(goal);
    await _db.into(_db.goals).insertOnConflictUpdate(_toCompanion(goal));
  }

  @override
  Future<void> update(Goal goal) async {
    _assertValid(goal);
    await _db.into(_db.goals).insertOnConflictUpdate(_toCompanion(goal));
  }

  @override
  Future<void> softDelete(String id) async {
    final nowIso = DateTime.now().toIso8601String();
    await (_db.update(_db.goals)..where((t) => t.id.equals(id))).write(
      db.GoalsCompanion(
        deletedAt: Value(nowIso),
        updatedAt: Value(nowIso),
      ),
    );
  }

  @override
  Future<List<Goal>> syncTrackerSourcedGoals({
    required String userId,
    required DateTime now,
  }) async {
    final all = await getAll(userId: userId);
    final updated = <Goal>[];

    await _db.transaction(() async {
      for (final goal in all) {
        var next = goal;
        if (goal.progressSource == GoalProgressSource.tracker &&
            goal.referenceId != null &&
            goal.referenceId!.isNotEmpty) {
          final startIso = goal.startDate.toIso8601String();
          if (goal.type == GoalType.kebiasaan) {
            final rows = await _db
                .customSelect(
                  '''
                  SELECT DISTINCT substr(waktu, 1, 10) AS day_iso
                  FROM tracker_records
                  WHERE tracker_id = ?
                    AND deleted_at IS NULL
                    AND waktu >= ?
                  ORDER BY day_iso ASC
                  ''',
                  variables: [
                    Variable.withString(goal.referenceId!),
                    Variable.withString(startIso),
                  ],
                  readsFrom: {_db.trackerRecords},
                )
                .get();
            final dates = rows
                .map((r) => r.read<String>('day_iso'))
                .where((d) => d.length == 10)
                .toList();
            next = next.copyWith(
              habitDates: dates,
              currentValue: dates.length.toDouble(),
            );
          } else if (goal.referenceFieldId != null &&
              goal.referenceFieldId!.isNotEmpty) {
            final row = await _db
                .customSelect(
                  '''
                  SELECT COALESCE(SUM(tv.nilai_angka), 0) AS total_val
                  FROM tracker_values tv
                  INNER JOIN tracker_records tr ON tr.id = tv.record_id
                  WHERE tr.tracker_id = ?
                    AND tr.deleted_at IS NULL
                    AND tr.waktu >= ?
                    AND tv.field_id = ?
                    AND tv.nilai_angka IS NOT NULL
                  ''',
                  variables: [
                    Variable.withString(goal.referenceId!),
                    Variable.withString(startIso),
                    Variable.withString(goal.referenceFieldId!),
                  ],
                  readsFrom: {_db.trackerRecords, _db.trackerValues},
                )
                .getSingle();
            final sumVal = (row.data['total_val'] as num?)?.toDouble() ?? 0;
            next = next.copyWith(currentValue: goal.initialValue + sumVal);
          } else {
            final row = await _db
                .customSelect(
                  '''
                  SELECT COUNT(*) AS cnt
                  FROM tracker_records
                  WHERE tracker_id = ?
                    AND deleted_at IS NULL
                    AND waktu >= ?
                  ''',
                  variables: [
                    Variable.withString(goal.referenceId!),
                    Variable.withString(startIso),
                  ],
                  readsFrom: {_db.trackerRecords},
                )
                .getSingle();
            final cnt = (row.read<int?>('cnt') ?? 0).toDouble();
            next = next.copyWith(currentValue: goal.initialValue + cnt);
          }
        }

        final evaluatedStatus = GoalProgressCalculator.evaluateStatus(
          next,
          now: now,
        );
        if (evaluatedStatus != next.status ||
            next.currentValue != goal.currentValue ||
            next.habitDates.length != goal.habitDates.length) {
          next = next.copyWith(
            status: evaluatedStatus,
            completedAt:
                evaluatedStatus == GoalStatus.tercapai && next.completedAt == null
                    ? now
                    : next.completedAt,
            clearCompletedAt: evaluatedStatus != GoalStatus.tercapai,
            updatedAt: now,
          );
          await _db.into(_db.goals).insertOnConflictUpdate(_toCompanion(next));
          updated.add(next);
        }
      }
    });

    return updated;
  }

  void _assertValid(Goal goal) {
    final errors = GoalValidator.validate(goal);
    if (errors.isNotEmpty) {
      throw ValidationFailure(errors.values.first, fieldErrors: errors);
    }
  }

  db.GoalsCompanion _toCompanion(Goal g) {
    return db.GoalsCompanion.insert(
      id: g.id,
      userId: g.userId,
      judul: g.title.trim(),
      deskripsi: Value(
        g.description?.trim().isEmpty == true ? null : g.description?.trim(),
      ),
      kategoriTarget: Value(g.category.code),
      tipeNilai: g.type.code,
      nilaiAwal: Value(g.initialValue),
      targetNilai: g.targetValue,
      tercapai: Value(g.currentValue),
      satuan: Value(g.unit.trim()),
      tanggalMulai: g.startDate.toIso8601String(),
      tenggat: Value(g.deadline?.toIso8601String()),
      sumberProgres: Value(g.progressSource.code),
      idReferensi: Value(g.referenceId),
      idFieldReferensi: Value(g.referenceFieldId),
      milestone: Value(
        g.milestones.isEmpty
            ? null
            : jsonEncode(g.milestones.map((m) => m.toJson()).toList()),
      ),
      habitDates: Value(
        g.habitDates.isEmpty ? null : jsonEncode(g.habitDates.toSet().toList()..sort()),
      ),
      status: Value(g.status.code),
      tanggalSelesai: Value(g.completedAt?.toIso8601String()),
      createdAt: g.createdAt.toIso8601String(),
      updatedAt: g.updatedAt.toIso8601String(),
      deletedAt: Value(g.deletedAt?.toIso8601String()),
    );
  }

  Goal _mapRow(db.Goal r) {
    var milestones = <GoalMilestone>[];
    if (r.milestone != null && r.milestone!.isNotEmpty) {
      try {
        final decoded = jsonDecode(r.milestone!) as List<dynamic>;
        milestones = decoded
            .map((e) => GoalMilestone.fromJson(e as Map<String, dynamic>))
            .toList();
      } catch (_) {}
    }

    var habitDates = <String>[];
    if (r.habitDates != null && r.habitDates!.isNotEmpty) {
      try {
        final decoded = jsonDecode(r.habitDates!) as List<dynamic>;
        habitDates = decoded.map((e) => e.toString()).toList();
      } catch (_) {}
    }

    return Goal(
      id: r.id,
      userId: r.userId,
      title: r.judul,
      description: r.deskripsi,
      category: GoalCategory.fromCode(r.kategoriTarget),
      type: GoalType.fromCode(r.tipeNilai),
      initialValue: r.nilaiAwal,
      targetValue: r.targetNilai,
      currentValue: r.tercapai,
      unit: r.satuan,
      startDate: DateTime.parse(r.tanggalMulai),
      deadline: r.tenggat != null ? DateTime.tryParse(r.tenggat!) : null,
      progressSource: GoalProgressSource.fromCode(r.sumberProgres),
      referenceId: r.idReferensi,
      referenceFieldId: r.idFieldReferensi,
      milestones: milestones,
      habitDates: habitDates,
      status: GoalStatus.fromCode(r.status),
      completedAt: r.tanggalSelesai != null
          ? DateTime.tryParse(r.tanggalSelesai!)
          : null,
      createdAt: DateTime.parse(r.createdAt),
      updatedAt: DateTime.parse(r.updatedAt),
      deletedAt: r.deletedAt != null ? DateTime.tryParse(r.deletedAt!) : null,
    );
  }
}
