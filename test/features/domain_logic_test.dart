import 'package:flutter_test/flutter_test.dart';

import 'package:lifeos/core/constants/app_constants.dart';
import 'package:lifeos/core/utils/csv_exporter.dart';
import 'package:lifeos/core/utils/id_generator.dart';
import 'package:lifeos/features/goal/domain/goal_models.dart';
import 'package:lifeos/features/notification/domain/notification_models.dart';
import 'package:lifeos/features/schedule/domain/schedule_models.dart';
import 'package:lifeos/features/tracker/domain/tracker_models.dart';

void main() {
  group('DndPolicy (FR-NOTIF-01 / SDD 6.7)', () {
    const prefs = NotificationPreferences(
      dndEnabled: true,
      dndStart: '22:00',
      dndEnd: '06:00',
    );

    test('notifikasi kritis jadwal tidak ditunda saat jam tenang', () {
      final requested = DateTime(2026, 12, 16, 23, 30);
      final resolved = DndPolicy.resolveDeliveryTime(
        requested: requested,
        type: NotificationType.jadwal,
        prefs: prefs,
      );
      expect(resolved, requested);
    });

    test('notifikasi non-kritis malam hari ditunda ke pukul 06:00 esoknya', () {
      final requested = DateTime(2026, 12, 16, 23, 15);
      final resolved = DndPolicy.resolveDeliveryTime(
        requested: requested,
        type: NotificationType.target,
        prefs: prefs,
      );
      expect(resolved, DateTime(2026, 12, 17, 6, 0));
    });

    test('notifikasi non-kritis dini hari ditunda ke 06:00 hari yang sama', () {
      final requested = DateTime(2026, 12, 17, 2, 0);
      final resolved = DndPolicy.resolveDeliveryTime(
        requested: requested,
        type: NotificationType.anggaran,
        prefs: prefs,
      );
      expect(resolved, DateTime(2026, 12, 17, 6, 0));
    });
  });

  group('ScheduleValidator & RecurrenceExpander (TC-07)', () {
    test('menolak jadwal bila waktu selesai <= waktu mulai', () {
      final now = DateTime(2026, 12, 16, 9, 0);
      final s = Schedule(
        id: 's1',
        userId: AppConstants.defaultLocalUserId,
        title: 'Kuliah',
        category: ScheduleCategory.kuliah,
        startTime: now,
        endTime: now,
        durationMinutes: 0,
        priority: SchedulePriority.sedang,
        recurrence: RecurrencePattern.sekali,
        reminderMinutes: 15,
        status: ScheduleStatus.aktif,
        createdAt: now,
        updatedAt: now,
      );
      final errors = ScheduleValidator.validate(s);
      expect(errors.containsKey('duration'), isTrue);
    });

    test('ekspansi mingguan Senin & Rabu selama 2 pekan menghasilkan 4 sesi', () {
      final monday = DateTime(2026, 12, 14, 8, 0); // Senin
      final until = DateTime(2026, 12, 27); // Minggu pekan ke-2
      final base = Schedule(
        id: 's-base',
        userId: AppConstants.defaultLocalUserId,
        title: 'Pemrograman Mobile',
        category: ScheduleCategory.kuliah,
        startTime: monday,
        endTime: monday.add(const Duration(minutes: 90)),
        durationMinutes: 90,
        priority: SchedulePriority.tinggi,
        recurrence: RecurrencePattern.mingguan,
        recurrenceDays: const [1, 3],
        repeatUntil: until,
        reminderMinutes: 15,
        status: ScheduleStatus.aktif,
        createdAt: monday,
        updatedAt: monday,
      );
      final list = RecurrenceExpander.expand(base);
      expect(list.length, 4);
      expect(list.map((e) => e.seriesId).toSet().length, 1);
      expect(list.every((e) => e.startTime.weekday == 1 || e.startTime.weekday == 3), isTrue);
    });
  });

  group('GoalProgressCalculator (FR-GOAL-01)', () {
    test('menghitung persentase, sisa, dan laju harian target numerik', () {
      final start = DateTime(2026, 12, 1);
      final now = DateTime(2026, 12, 10);
      final deadline = DateTime(2026, 12, 20);
      final goal = Goal(
        id: 'g1',
        userId: AppConstants.defaultLocalUserId,
        title: 'Baca Buku',
        category: GoalCategory.akademik,
        type: GoalType.numerik,
        initialValue: 0,
        targetValue: 100,
        currentValue: 40,
        unit: 'hal',
        startDate: start,
        deadline: deadline,
        progressSource: GoalProgressSource.manual,
        status: GoalStatus.aktif,
        createdAt: start,
        updatedAt: now,
      );
      final m = goal.metrics(now: now);
      expect(m.percentage, closeTo(40, 0.01));
      expect(m.remainingValue, 60);
      expect(m.remainingDays, 10);
      expect(m.requiredDailyRate, closeTo(6, 0.01));
    });

    test('menghitung streak kebiasaan berurutan dan terpanjang', () {
      final streaks = GoalProgressCalculator.calculateHabitStreaks(
        const ['2026-12-01', '2026-12-02', '2026-12-03', '2026-12-04', '2026-12-15', '2026-12-16'],
        DateTime(2026, 12, 16),
      );
      expect(streaks.longest, 4);
      expect(streaks.current, 2);
    });
  });

  group('TrackerValidator & Templates (FR-TRK-01 / TC-09)', () {
    test('menyediakan 7 template bawaan sesuai SRS/PRD', () {
      expect(TrackerTemplates.defaults.length, 7);
    });

    test('menolak nama kolom duplikat (case-insensitive)', () {
      final now = DateTime.now();
      final tracker = Tracker(
        id: 't1',
        userId: AppConstants.defaultLocalUserId,
        name: 'Uji',
        iconName: 'table_chart',
        frequency: TrackerFrequency.bebas,
        defaultView: TrackerViewMode.tabel,
        createdAt: now,
        updatedAt: now,
        fields: const [
          TrackerField(
            id: 'f1',
            trackerId: 't1',
            label: 'Jarak',
            type: TrackerFieldType.desimal,
            sortOrder: 0,
          ),
          TrackerField(
            id: 'f2',
            trackerId: 't1',
            label: 'jarak',
            type: TrackerFieldType.desimal,
            sortOrder: 1,
          ),
        ],
      );
      final errors = TrackerValidator.validateSchema(tracker);
      expect(errors.containsKey('field_f2'), isTrue);
    });

    test('menolak record bila kolom wajib kosong dan memakai pesan kustom', () {
      const field = TrackerField(
        id: 'f1',
        trackerId: 't1',
        label: 'Durasi',
        type: TrackerFieldType.bilanganBulat,
        isRequired: true,
        minValue: 1,
        errorMessage: 'Isi durasi minimal 1 menit',
        sortOrder: 0,
      );
      final errors = TrackerValidator.validateRecord(
        fields: const [field],
        values: const {},
      );
      expect(errors['f1'], 'Isi durasi minimal 1 menit');
    });
  });

  group('Utilities', () {
    test('encodeCsvRows meng-escape koma dan tanda kutip', () {
      final csv = encodeCsvRows([
        ['Judul', 'Catatan'],
        ['Lari, Pagi', 'Target "5 km"'],
      ]);
      expect(csv, 'Judul,Catatan\r\n"Lari, Pagi","Target ""5 km"""\r\n');
    });

    test('stableNotificationId konsisten untuk referenceId yang sama', () {
      expect(
        IdGenerator.stableNotificationId('schedule:abc'),
        IdGenerator.stableNotificationId('schedule:abc'),
      );
    });
  });
}
