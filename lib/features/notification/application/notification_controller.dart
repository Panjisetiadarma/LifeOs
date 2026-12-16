import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../core/utils/date_formatters.dart';
import '../../../core/utils/id_generator.dart';
import '../../goal/domain/goal_models.dart';
import '../../schedule/domain/schedule_models.dart';
import '../../tracker/domain/tracker_models.dart';
import '../domain/notification_models.dart';

/// Layanan lintas modul untuk penjadwalan pengingat lokal (FR-NOTIF-01, SDD 6.1).
class NotificationService {
  NotificationService(this._repository);

  final NotificationRepository _repository;

  static const String morningSummaryRef = 'summary:morning';
  static const String eveningSummaryRef = 'summary:evening';

  static String scheduleRef(String scheduleId) => 'schedule:$scheduleId';
  static String trackerRef(String trackerId) => 'tracker:$trackerId';
  static String trackerSecondRef(String trackerId) => 'tracker_second:$trackerId';
  static String goalRef(String goalId) => 'goal:$goalId';

  Future<void> initialize() => _repository.initialize();

  Future<void> scheduleForSchedule(Schedule schedule) async {
    final ref = scheduleRef(schedule.id);
    if (schedule.reminderMinutes <= 0 ||
        schedule.status != ScheduleStatus.aktif ||
        schedule.deletedAt != null) {
      await _repository.cancelByReference(ref);
      return;
    }
    final triggerAt = schedule.startTime.subtract(
      Duration(minutes: schedule.reminderMinutes),
    );
    if (!triggerAt.isAfter(DateTime.now())) return;
    final now = DateTime.now();
    await _repository.schedule(
      NotificationItem(
        id: IdGenerator.uuidV4(),
        userId: schedule.userId,
        title: 'Pengingat Jadwal: ${schedule.title}',
        body:
            'Dimulai ${schedule.reminderMinutes} menit lagi (${AppDateUtils.formatTime(schedule.startTime)})${schedule.location != null && schedule.location!.isNotEmpty ? ' • ${schedule.location}' : ''}.',
        type: NotificationType.jadwal,
        scheduledAt: triggerAt,
        referenceId: ref,
        status: NotificationStatus.menunggu,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<void> cancelForSchedule(String scheduleId) =>
      _repository.cancelByReference(scheduleRef(scheduleId));

  Future<void> scheduleForTracker(Tracker tracker) async {
    final ref = trackerRef(tracker.id);
    final secondRef = trackerSecondRef(tracker.id);
    if (tracker.deletedAt != null ||
        tracker.isArchived ||
        tracker.reminderTime == null) {
      await _repository.cancelByReference(ref);
      await _repository.cancelByReference(secondRef);
      return;
    }
    final parsed = AppDateUtils.parseHourMinute(tracker.reminderTime);
    if (parsed == null) return;

    await _repository.scheduleDaily(
      referenceId: ref,
      userId: tracker.userId,
      title: 'Saatnya mengisi ${tracker.name}',
      body: 'Catat progres harianmu agar streak tetap terjaga.',
      type: NotificationType.tracker,
      hour: parsed.hour,
      minute: parsed.minute,
    );

    // UC-04: Pengingat kedua 2 jam kemudian (maks pukul 23:00) bila sebelum jam 21:00.
    if (parsed.hour <= 21) {
      await _repository.scheduleDaily(
        referenceId: secondRef,
        userId: tracker.userId,
        title: 'Belum mengisi ${tracker.name} hari ini?',
        body: 'Luangkan sebentar untuk melengkapi catatanmu sebelum hari berakhir.',
        type: NotificationType.tracker,
        hour: parsed.hour + 2,
        minute: parsed.minute,
      );
    } else {
      await _repository.cancelByReference(secondRef);
    }
  }

  Future<void> cancelForTracker(String trackerId) async {
    await _repository.cancelByReference(trackerRef(trackerId));
    await _repository.cancelByReference(trackerSecondRef(trackerId));
  }

  Future<void> scheduleForGoal(Goal goal) async {
    final ref = goalRef(goal.id);
    final now = DateTime.now();
    if (goal.deletedAt != null ||
        goal.status != GoalStatus.aktif ||
        goal.deadline == null) {
      await _repository.cancelByReference(ref);
      return;
    }
    final metrics = goal.metrics(now: now);
    if (metrics.percentage >= 50) {
      await _repository.cancelByReference(ref);
      return;
    }
    final dl = goal.deadline!;
    // Jadwalkan pengingat 1 hari sebelum tenggat pada pukul 09:00.
    final triggerAt = DateTime(dl.year, dl.month, dl.day, 9, 0)
        .subtract(const Duration(days: 1));
    if (!triggerAt.isAfter(now)) return;

    await _repository.schedule(
      NotificationItem(
        id: IdGenerator.uuidV4(),
        userId: goal.userId,
        title: 'Tenggat Target Mendekat: ${goal.title}',
        body:
            'Capaian saat ini ${metrics.percentage.toStringAsFixed(0)}%. Tenggat ${AppDateUtils.formatDate(dl)}.',
        type: NotificationType.target,
        scheduledAt: triggerAt,
        referenceId: ref,
        status: NotificationStatus.menunggu,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<void> cancelForGoal(String goalId) =>
      _repository.cancelByReference(goalRef(goalId));

  /// Sinkronkan ringkasan pagi & malam sesuai preferensi (FR-NOTIF-01).
  Future<void> syncDailySummaries(
    String userId,
    NotificationPreferences prefs,
  ) async {
    if (prefs.morningSummaryEnabled) {
      final parsed = AppDateUtils.parseHourMinute(prefs.morningTime);
      if (parsed != null) {
        await _repository.scheduleDaily(
          referenceId: morningSummaryRef,
          userId: userId,
          title: 'Ringkasan Pagi LifeOS',
          body: 'Cek agenda hari ini dan pantau sisa anggaranmu.',
          type: NotificationType.ringkasan,
          hour: parsed.hour,
          minute: parsed.minute,
        );
      }
    } else {
      await _repository.cancelByReference(morningSummaryRef);
    }

    if (prefs.eveningSummaryEnabled) {
      final parsed = AppDateUtils.parseHourMinute(prefs.eveningTime);
      if (parsed != null) {
        await _repository.scheduleDaily(
          referenceId: eveningSummaryRef,
          userId: userId,
          title: 'Ringkasan Malam LifeOS',
          body: 'Tinjau capaian tracker dan pengeluaranmu hari ini.',
          type: NotificationType.ringkasan,
          hour: parsed.hour,
          minute: parsed.minute,
        );
      }
    } else {
      await _repository.cancelByReference(eveningSummaryRef);
    }
  }
}

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService(ref.watch(notificationRepositoryProvider));
});

class NotificationCenterState {
  const NotificationCenterState({
    required this.history,
    required this.preferences,
    required this.hasPermission,
  });

  final List<NotificationItem> history;
  final NotificationPreferences preferences;
  final bool hasPermission;

  int get unreadCount =>
      history.where((n) => n.status == NotificationStatus.terkirim).length;
}

class NotificationController extends AsyncNotifier<NotificationCenterState> {
  @override
  Future<NotificationCenterState> build() async {
    return _load();
  }

  Future<NotificationCenterState> _load() async {
    final repo = ref.read(notificationRepositoryProvider);
    final userId = ref.read(activeUserIdProvider);
    await repo.syncDeliveredStatuses(DateTime.now());
    final results = await (
      repo.getHistory(userId: userId),
      repo.getPreferences(),
      repo.hasNotificationPermission(),
    ).wait;
    return NotificationCenterState(
      history: results.$1,
      preferences: results.$2,
      hasPermission: results.$3,
    );
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard(_load);
  }

  Future<void> requestPermission() async {
    final repo = ref.read(notificationRepositoryProvider);
    await repo.requestNotificationPermission();
    await repo.requestExactAlarmPermission();
    state = await AsyncValue.guard(_load);
  }

  Future<void> updatePreferences(NotificationPreferences next) async {
    state = await AsyncValue.guard(() async {
      final repo = ref.read(notificationRepositoryProvider);
      final service = ref.read(notificationServiceProvider);
      final userId = ref.read(activeUserIdProvider);
      await repo.savePreferences(next);
      await service.syncDailySummaries(userId, next);
      return _load();
    });
  }

  Future<void> markAsRead(String id) async {
    state = await AsyncValue.guard(() async {
      await ref.read(notificationRepositoryProvider).markAsRead(id);
      return _load();
    });
  }

  Future<void> markAllAsRead() async {
    state = await AsyncValue.guard(() async {
      final userId = ref.read(activeUserIdProvider);
      await ref.read(notificationRepositoryProvider).markAllAsRead(userId);
      return _load();
    });
  }

  Future<void> deleteItem(String id) async {
    state = await AsyncValue.guard(() async {
      await ref.read(notificationRepositoryProvider).deleteNotification(id);
      return _load();
    });
  }
}

final notificationControllerProvider =
    AsyncNotifierProvider<NotificationController, NotificationCenterState>(
      NotificationController.new,
    );
