import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lifeos/core/constants/app_constants.dart';
import 'package:lifeos/core/database/app_database.dart';
import 'package:lifeos/core/error/failures.dart';
import 'package:lifeos/core/utils/id_generator.dart';
import 'package:lifeos/features/goal/data/goal_repository_impl.dart';
import 'package:lifeos/features/goal/domain/goal_models.dart' as gm;
import 'package:lifeos/features/notification/data/local_notification_data_source.dart';
import 'package:lifeos/features/notification/data/notification_repository_impl.dart';
import 'package:lifeos/features/notification/domain/notification_models.dart'
    as nm;
import 'package:lifeos/features/schedule/data/schedule_repository_impl.dart';
import 'package:lifeos/features/schedule/domain/schedule_models.dart' as sm;
import 'package:lifeos/features/tracker/data/tracker_repository_impl.dart';
import 'package:lifeos/features/tracker/domain/tracker_models.dart' as tm;

void main() {
  late AppDatabase db;
  late ScheduleRepositoryImpl scheduleRepo;
  late TrackerRepositoryImpl trackerRepo;
  late GoalRepositoryImpl goalRepo;
  late NotificationRepositoryImpl notifRepo;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await db.ensureDefaultLocalUser();
    scheduleRepo = ScheduleRepositoryImpl(db);
    trackerRepo = TrackerRepositoryImpl(db);
    goalRepo = GoalRepositoryImpl(db);
    notifRepo = NotificationRepositoryImpl(db, LocalNotificationDataSource());
  });

  tearDown(() async {
    await db.close();
  });

  test('SQLCipher aktif pada pustaka sqlite3 yang dimuat', () async {
    final rows = await db.customSelect('PRAGMA cipher_version;').get();
    expect(rows, isNotEmpty);
  });

  test('TC-08, TC-09, TC-10: tracker dinamis, validasi wajib, agregat, & 30-day trash', () async {
    final now = DateTime(2026, 12, 16, 10, 0);
    final tracker = tm.Tracker(
      id: 'trk-1',
      userId: AppConstants.defaultLocalUserId,
      name: 'Olahraga',
      iconName: 'fitness_center',
      frequency: tm.TrackerFrequency.harian,
      defaultView: tm.TrackerViewMode.tabel,
      createdAt: now,
      updatedAt: now,
      fields: const [
        tm.TrackerField(
          id: 'f-judul',
          trackerId: 'trk-1',
          label: 'Nama',
          type: tm.TrackerFieldType.teksPendek,
          isRequired: true,
          sortOrder: 0,
        ),
        tm.TrackerField(
          id: 'f-jarak',
          trackerId: 'trk-1',
          label: 'Jarak',
          type: tm.TrackerFieldType.desimal,
          unit: 'km',
          sortOrder: 1,
        ),
        tm.TrackerField(
          id: 'f-jenis',
          trackerId: 'trk-1',
          label: 'Jenis',
          type: tm.TrackerFieldType.pilihanTunggal,
          options: ['Lari', 'Sepeda'],
          sortOrder: 2,
        ),
        tm.TrackerField(
          id: 'f-tgl',
          trackerId: 'trk-1',
          label: 'Tanggal',
          type: tm.TrackerFieldType.tanggal,
          sortOrder: 3,
        ),
      ],
    );

    await trackerRepo.saveSchema(tracker);
    final loaded = await trackerRepo.getById('trk-1');
    expect(loaded, isNotNull);
    expect(loaded!.fields.length, 4);

    // TC-09: kolom wajib kosong ditolak di lapisan repository.
    await expectLater(
      trackerRepo.saveRecord(
        tracker: loaded,
        record: tm.TrackerRecord(
          id: 'rec-bad',
          trackerId: 'trk-1',
          recordedAt: now,
          summaryTitle: '',
          createdAt: now,
          updatedAt: now,
          values: const {},
        ),
      ),
      throwsA(isA<ValidationFailure>()),
    );

    // TC-10: isi 5 catatan angka berbeda (2, 4, 6, 8, 10).
    for (final km in [2.0, 4.0, 6.0, 8.0, 10.0]) {
      final recId = 'rec-${km.round()}';
      await trackerRepo.saveRecord(
        tracker: loaded,
        record: tm.TrackerRecord(
          id: recId,
          trackerId: 'trk-1',
          recordedAt: now.add(Duration(minutes: km.round())),
          summaryTitle: '',
          createdAt: now,
          updatedAt: now,
          values: {
            'f-judul': tm.TrackerValue(
              id: IdGenerator.uuidV4(),
              recordId: recId,
              fieldId: 'f-judul',
              textValue: 'Sesi ${km.round()}',
            ),
            'f-jarak': tm.TrackerValue(
              id: IdGenerator.uuidV4(),
              recordId: recId,
              fieldId: 'f-jarak',
              numberValue: km,
            ),
          },
        ),
      );
    }

    final aggs = await trackerRepo.computeAggregations(
      trackerId: 'trk-1',
      fields: loaded.fields,
    );
    final jarakAgg = aggs.firstWhere((a) => a.fieldId == 'f-jarak');
    expect(jarakAgg.totalRecords, 5);
    expect(jarakAgg.sum, closeTo(30, 0.001));
    expect(jarakAgg.avg, closeTo(6, 0.001));
    expect(jarakAgg.min, closeTo(2, 0.001));
    expect(jarakAgg.max, closeTo(10, 0.001));

    // Sinkronisasi progres target otomatis dari tracker.
    await goalRepo.save(
      gm.Goal(
        id: 'goal-1',
        userId: AppConstants.defaultLocalUserId,
        title: 'Lari 50 km',
        category: gm.GoalCategory.kesehatan,
        type: gm.GoalType.numerik,
        initialValue: 0,
        targetValue: 50,
        currentValue: 0,
        unit: 'km',
        startDate: DateTime(2026, 12, 1),
        progressSource: gm.GoalProgressSource.tracker,
        referenceId: 'trk-1',
        referenceFieldId: 'f-jarak',
        status: gm.GoalStatus.aktif,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await goalRepo.syncTrackerSourcedGoals(
      userId: AppConstants.defaultLocalUserId,
      now: now,
    );
    final syncedGoal = await goalRepo.getById('goal-1');
    expect(syncedGoal!.currentValue, closeTo(30, 0.001));

    // Soft delete -> Sampah -> Restore -> Hapus permanen (CASCADE).
    await trackerRepo.softDeleteTracker('trk-1', now);
    expect((await trackerRepo.getAllActive(userId: AppConstants.defaultLocalUserId)), isEmpty);
    expect((await trackerRepo.getDeletedTrash(userId: AppConstants.defaultLocalUserId)).length, 1);

    await trackerRepo.restoreTracker('trk-1');
    expect((await trackerRepo.getAllActive(userId: AppConstants.defaultLocalUserId)).length, 1);

    await trackerRepo.permanentlyDeleteTracker('trk-1');
    final leftoverValues = await db.customSelect('SELECT COUNT(*) AS c FROM tracker_values').getSingle();
    expect(leftoverValues.read<int>('c'), 0);
  });

  test('ScheduleRepositoryImpl menyimpan rangkaian & menghitung statistik durasi', () async {
    final monday = DateTime(2026, 12, 14, 8, 0);
    final base = sm.Schedule(
      id: 'sch-1',
      userId: AppConstants.defaultLocalUserId,
      title: 'Basis Data',
      category: sm.ScheduleCategory.kuliah,
      startTime: monday,
      endTime: monday.add(const Duration(minutes: 100)),
      durationMinutes: 100,
      priority: sm.SchedulePriority.sedang,
      recurrence: sm.RecurrencePattern.mingguan,
      recurrenceDays: const [1],
      repeatUntil: DateTime(2026, 12, 28),
      reminderMinutes: 15,
      status: sm.ScheduleStatus.aktif,
      createdAt: monday,
      updatedAt: monday,
    );
    final occs = sm.RecurrenceExpander.expand(base);
    expect(occs.length, 3);
    await scheduleRepo.saveOccurrences(occs);

    final stats = await scheduleRepo.getDurationStats(
      userId: AppConstants.defaultLocalUserId,
      start: DateTime(2026, 12, 1),
      end: DateTime(2027, 1, 1),
    );
    expect(stats.single.totalMinutes, 300);
    expect(stats.single.count, 3);
  });

  test('NotificationRepositoryImpl mencegah duplikasi berdasarkan referenceId', () async {
    final now = DateTime.now();
    final future = now.add(const Duration(hours: 3));
    for (var i = 0; i < 2; i++) {
      await notifRepo.schedule(
        nm.NotificationItem(
          id: IdGenerator.uuidV4(),
          userId: AppConstants.defaultLocalUserId,
          title: 'Pengingat #$i',
          body: 'Isi pengingat',
          type: nm.NotificationType.jadwal,
          scheduledAt: future,
          referenceId: 'schedule:same-id',
          status: nm.NotificationStatus.menunggu,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }
    final history = await notifRepo.getHistory(
      userId: AppConstants.defaultLocalUserId,
    );
    expect(history.length, 1);
    expect(history.single.title, 'Pengingat #1');
  });
}
