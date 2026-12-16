import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/database/app_database.dart' as db;
import '../../../core/utils/id_generator.dart';
import '../domain/notification_models.dart';
import 'local_notification_data_source.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  NotificationRepositoryImpl(this._db, this._localDataSource);

  final db.AppDatabase _db;
  final LocalNotificationDataSource _localDataSource;

  @override
  Future<void> initialize() => _localDataSource.initialize();

  @override
  Future<bool> hasNotificationPermission() =>
      _localDataSource.hasPermission();

  @override
  Future<bool> requestNotificationPermission() =>
      _localDataSource.requestPermission();

  @override
  Future<bool> requestExactAlarmPermission() =>
      _localDataSource.requestExactAlarmPermission();

  @override
  Future<NotificationPreferences> getPreferences() async {
    final raw = await _db.readSetting(AppConstants.settingNotificationPrefs);
    if (raw == null || raw.isEmpty) return const NotificationPreferences();
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return NotificationPreferences.fromJson(decoded);
    } catch (_) {
      return const NotificationPreferences();
    }
  }

  @override
  Future<void> savePreferences(NotificationPreferences preferences) async {
    await _db.writeSetting(
      AppConstants.settingNotificationPrefs,
      jsonEncode(preferences.toJson()),
    );
  }

  @override
  Future<List<NotificationItem>> getHistory({
    String? userId,
    int limit = 100,
  }) async {
    final query = _db.select(_db.notifications)
      ..where((t) => t.deletedAt.isNull())
      ..orderBy([(t) => OrderingTerm.desc(t.jadwalTerbit)])
      ..limit(limit);
    if (userId != null) {
      query.where((t) => t.userId.equals(userId));
    }
    final rows = await query.get();
    return rows.map(_mapRow).toList();
  }

  @override
  Future<void> schedule(NotificationItem item) async {
    final prefs = await getPreferences();
    if (!prefs.isTypeEnabled(item.type)) {
      if (item.referenceId != null) {
        await cancelByReference(item.referenceId!);
      }
      return;
    }

    final effectiveTime = DndPolicy.resolveDeliveryTime(
      requested: item.scheduledAt,
      type: item.type,
      prefs: prefs,
    );
    final refKey = item.referenceId ?? item.id;
    final nowIso = DateTime.now().toIso8601String();
    final status = effectiveTime.isAfter(DateTime.now())
        ? NotificationStatus.menunggu
        : NotificationStatus.terkirim;

    await _db.transaction(() async {
      // Cegah duplikasi untuk referensi yang sama (SDD 6.7).
      if (item.referenceId != null) {
        await (_db.delete(_db.notifications)
              ..where((t) => t.referensiId.equals(item.referenceId!)))
            .go();
      }
      await _db
          .into(_db.notifications)
          .insertOnConflictUpdate(
            db.NotificationsCompanion.insert(
              id: item.id,
              userId: item.userId,
              judul: _truncate(item.title, 120),
              isi: _truncate(item.body, 255),
              jenis: item.type.code,
              jadwalTerbit: effectiveTime.toIso8601String(),
              referensiId: Value(refKey),
              status: Value(status.code),
              createdAt: item.createdAt.toIso8601String(),
              updatedAt: nowIso,
            ),
          );
    });

    await _localDataSource.scheduleOneShot(
      id: IdGenerator.stableNotificationId(refKey),
      title: _truncate(item.title, 120),
      body: _truncate(item.body, 255),
      scheduledAt: effectiveTime,
      payload: '${item.type.code}:$refKey',
    );
  }

  @override
  Future<void> scheduleDaily({
    required String referenceId,
    required String userId,
    required String title,
    required String body,
    required NotificationType type,
    required int hour,
    required int minute,
  }) async {
    final prefs = await getPreferences();
    if (!prefs.isTypeEnabled(type)) {
      await cancelByReference(referenceId);
      return;
    }
    final now = DateTime.now();
    var next = DateTime(now.year, now.month, now.day, hour, minute);
    if (!next.isAfter(now)) {
      next = next.add(const Duration(days: 1));
    }
    final effective = DndPolicy.resolveDeliveryTime(
      requested: next,
      type: type,
      prefs: prefs,
    );

    await _db.transaction(() async {
      await (_db.delete(_db.notifications)
            ..where((t) => t.referensiId.equals(referenceId)))
          .go();
      await _db
          .into(_db.notifications)
          .insert(
            db.NotificationsCompanion.insert(
              id: IdGenerator.uuidV4(),
              userId: userId,
              judul: _truncate(title, 120),
              isi: _truncate(body, 255),
              jenis: type.code,
              jadwalTerbit: effective.toIso8601String(),
              referensiId: Value(referenceId),
              status: Value(NotificationStatus.menunggu.code),
              createdAt: now.toIso8601String(),
              updatedAt: now.toIso8601String(),
            ),
          );
    });

    await _localDataSource.scheduleDaily(
      id: IdGenerator.stableNotificationId(referenceId),
      title: _truncate(title, 120),
      body: _truncate(body, 255),
      hour: effective.hour,
      minute: effective.minute,
      payload: '${type.code}:$referenceId',
    );
  }

  @override
  Future<void> cancelByReference(String referenceId) async {
    await (_db.update(_db.notifications)
          ..where((t) => t.referensiId.equals(referenceId)))
        .write(
          db.NotificationsCompanion(
            deletedAt: Value(DateTime.now().toIso8601String()),
            updatedAt: Value(DateTime.now().toIso8601String()),
          ),
        );
    await _localDataSource.cancel(IdGenerator.stableNotificationId(referenceId));
  }

  @override
  Future<void> markAsRead(String id) async {
    await (_db.update(_db.notifications)..where((t) => t.id.equals(id))).write(
      db.NotificationsCompanion(
        status: Value(NotificationStatus.dibaca.code),
        updatedAt: Value(DateTime.now().toIso8601String()),
      ),
    );
  }

  @override
  Future<void> markAllAsRead(String userId) async {
    await (_db.update(_db.notifications)
          ..where(
            (t) =>
                t.userId.equals(userId) &
                t.deletedAt.isNull() &
                t.status.equals(NotificationStatus.terkirim.code),
          ))
        .write(
          db.NotificationsCompanion(
            status: Value(NotificationStatus.dibaca.code),
            updatedAt: Value(DateTime.now().toIso8601String()),
          ),
        );
  }

  @override
  Future<void> deleteNotification(String id) async {
    final row = await (_db.select(_db.notifications)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    await (_db.update(_db.notifications)..where((t) => t.id.equals(id))).write(
      db.NotificationsCompanion(
        deletedAt: Value(DateTime.now().toIso8601String()),
        updatedAt: Value(DateTime.now().toIso8601String()),
      ),
    );
    if (row?.referensiId != null) {
      await _localDataSource.cancel(
        IdGenerator.stableNotificationId(row!.referensiId!),
      );
    }
  }

  @override
  Future<void> syncDeliveredStatuses(DateTime now) async {
    final nowIso = now.toIso8601String();
    await (_db.update(_db.notifications)
          ..where(
            (t) =>
                t.deletedAt.isNull() &
                t.status.equals(NotificationStatus.menunggu.code) &
                t.jadwalTerbit.isSmallerOrEqualValue(nowIso),
          ))
        .write(
          db.NotificationsCompanion(
            status: Value(NotificationStatus.terkirim.code),
            updatedAt: Value(nowIso),
          ),
        );
  }

  NotificationItem _mapRow(db.Notification row) {
    return NotificationItem(
      id: row.id,
      userId: row.userId,
      title: row.judul,
      body: row.isi,
      type: NotificationType.fromCode(row.jenis),
      scheduledAt: DateTime.parse(row.jadwalTerbit),
      referenceId: row.referensiId,
      status: NotificationStatus.fromCode(row.status),
      createdAt: DateTime.parse(row.createdAt),
      updatedAt: DateTime.parse(row.updatedAt),
      deletedAt: row.deletedAt != null ? DateTime.tryParse(row.deletedAt!) : null,
    );
  }

  String _truncate(String input, int max) =>
      input.length <= max ? input : '${input.substring(0, max - 1)}…';
}
