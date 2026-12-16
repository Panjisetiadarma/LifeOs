/// Jenis notifikasi lokal (FR-NOTIF-01, SDD 3.4.12).
enum NotificationType {
  jadwal('jadwal', 'Jadwal'),
  tracker('tracker', 'Tracker'),
  anggaran('anggaran', 'Anggaran'),
  target('target', 'Target'),
  ringkasan('ringkasan', 'Ringkasan Harian');

  const NotificationType(this.code, this.label);
  final String code;
  final String label;

  /// SDD 6.7: Pengingat jadwal bersifat kritis dan tetap terbit saat DND aktif.
  bool get isCritical => this == NotificationType.jadwal;

  static NotificationType fromCode(String raw) {
    return NotificationType.values.firstWhere(
      (e) => e.code == raw,
      orElse: () => NotificationType.ringkasan,
    );
  }
}

/// Status notifikasi pada riwayat lokal.
enum NotificationStatus {
  menunggu('menunggu', 'Menunggu'),
  terkirim('terkirim', 'Terkirim'),
  dibaca('dibaca', 'Dibaca');

  const NotificationStatus(this.code, this.label);
  final String code;
  final String label;

  static NotificationStatus fromCode(String raw) {
    return NotificationStatus.values.firstWhere(
      (e) => e.code == raw,
      orElse: () => NotificationStatus.menunggu,
    );
  }
}

/// Entitas domain notifikasi (pure Dart, immutable).
class NotificationItem {
  const NotificationItem({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.type,
    required this.scheduledAt,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.referenceId,
    this.deletedAt,
  });

  final String id;
  final String userId;
  final String title;
  final String body;
  final NotificationType type;
  final DateTime scheduledAt;
  final String? referenceId;
  final NotificationStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  bool get isRead => status == NotificationStatus.dibaca;

  NotificationItem copyWith({
    String? title,
    String? body,
    NotificationType? type,
    DateTime? scheduledAt,
    String? referenceId,
    NotificationStatus? status,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) {
    return NotificationItem(
      id: id,
      userId: userId,
      title: title ?? this.title,
      body: body ?? this.body,
      type: type ?? this.type,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      referenceId: referenceId ?? this.referenceId,
      status: status ?? this.status,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }
}

/// Preferensi notifikasi per modul, ringkasan harian, & mode Jangan Ganggu (DND).
class NotificationPreferences {
  const NotificationPreferences({
    this.jadwalEnabled = true,
    this.trackerEnabled = true,
    this.anggaranEnabled = true,
    this.targetEnabled = true,
    this.morningSummaryEnabled = false,
    this.eveningSummaryEnabled = false,
    this.morningTime = '07:00',
    this.eveningTime = '21:00',
    this.dndEnabled = false,
    this.dndStart = '22:00',
    this.dndEnd = '06:00',
  });

  final bool jadwalEnabled;
  final bool trackerEnabled;
  final bool anggaranEnabled;
  final bool targetEnabled;
  final bool morningSummaryEnabled;
  final bool eveningSummaryEnabled;
  final String morningTime;
  final String eveningTime;
  final bool dndEnabled;
  final String dndStart;
  final String dndEnd;

  bool isTypeEnabled(NotificationType type) {
    return switch (type) {
      NotificationType.jadwal => jadwalEnabled,
      NotificationType.tracker => trackerEnabled,
      NotificationType.anggaran => anggaranEnabled,
      NotificationType.target => targetEnabled,
      NotificationType.ringkasan =>
        morningSummaryEnabled || eveningSummaryEnabled,
    };
  }

  NotificationPreferences copyWith({
    bool? jadwalEnabled,
    bool? trackerEnabled,
    bool? anggaranEnabled,
    bool? targetEnabled,
    bool? morningSummaryEnabled,
    bool? eveningSummaryEnabled,
    String? morningTime,
    String? eveningTime,
    bool? dndEnabled,
    String? dndStart,
    String? dndEnd,
  }) {
    return NotificationPreferences(
      jadwalEnabled: jadwalEnabled ?? this.jadwalEnabled,
      trackerEnabled: trackerEnabled ?? this.trackerEnabled,
      anggaranEnabled: anggaranEnabled ?? this.anggaranEnabled,
      targetEnabled: targetEnabled ?? this.targetEnabled,
      morningSummaryEnabled:
          morningSummaryEnabled ?? this.morningSummaryEnabled,
      eveningSummaryEnabled:
          eveningSummaryEnabled ?? this.eveningSummaryEnabled,
      morningTime: morningTime ?? this.morningTime,
      eveningTime: eveningTime ?? this.eveningTime,
      dndEnabled: dndEnabled ?? this.dndEnabled,
      dndStart: dndStart ?? this.dndStart,
      dndEnd: dndEnd ?? this.dndEnd,
    );
  }

  Map<String, dynamic> toJson() => {
    'jadwalEnabled': jadwalEnabled,
    'trackerEnabled': trackerEnabled,
    'anggaranEnabled': anggaranEnabled,
    'targetEnabled': targetEnabled,
    'morningSummaryEnabled': morningSummaryEnabled,
    'eveningSummaryEnabled': eveningSummaryEnabled,
    'morningTime': morningTime,
    'eveningTime': eveningTime,
    'dndEnabled': dndEnabled,
    'dndStart': dndStart,
    'dndEnd': dndEnd,
  };

  factory NotificationPreferences.fromJson(Map<String, dynamic> json) {
    return NotificationPreferences(
      jadwalEnabled: json['jadwalEnabled'] as bool? ?? true,
      trackerEnabled: json['trackerEnabled'] as bool? ?? true,
      anggaranEnabled: json['anggaranEnabled'] as bool? ?? true,
      targetEnabled: json['targetEnabled'] as bool? ?? true,
      morningSummaryEnabled: json['morningSummaryEnabled'] as bool? ?? false,
      eveningSummaryEnabled: json['eveningSummaryEnabled'] as bool? ?? false,
      morningTime: json['morningTime'] as String? ?? '07:00',
      eveningTime: json['eveningTime'] as String? ?? '21:00',
      dndEnabled: json['dndEnabled'] as bool? ?? false,
      dndStart: json['dndStart'] as String? ?? '22:00',
      dndEnd: json['dndEnd'] as String? ?? '06:00',
    );
  }
}

/// Kebijakan Mode Jangan Ganggu (DND) murni Dart (SDD 6.7).
abstract final class DndPolicy {
  /// Menentukan apakah [time] berada dalam rentang jam tenang [start]..[end].
  /// Mendukung rentang melewati tengah malam (mis. `22:00`–`06:00`).
  static bool isWithinQuietHours({
    required DateTime time,
    required String start,
    required String end,
  }) {
    final s = _toMinutes(start);
    final e = _toMinutes(end);
    if (s == null || e == null || s == e) return false;
    final current = time.hour * 60 + time.minute;
    if (s < e) {
      return current >= s && current < e;
    }
    return current >= s || current < e;
  }

  /// Menghitung waktu kirim efektif dengan mempertimbangkan DND.
  /// Notifikasi kritis (`jadwal`) tidak pernah ditunda.
  static DateTime resolveDeliveryTime({
    required DateTime requested,
    required NotificationType type,
    required NotificationPreferences prefs,
  }) {
    if (!prefs.dndEnabled || type.isCritical) return requested;
    if (!isWithinQuietHours(
      time: requested,
      start: prefs.dndStart,
      end: prefs.dndEnd,
    )) {
      return requested;
    }
    final endMinutes = _toMinutes(prefs.dndEnd);
    final startMinutes = _toMinutes(prefs.dndStart);
    if (endMinutes == null || startMinutes == null) return requested;

    final endHour = endMinutes ~/ 60;
    final endMinute = endMinutes % 60;
    final requestedMinutes = requested.hour * 60 + requested.minute;

    var targetDate = DateTime(
      requested.year,
      requested.month,
      requested.day,
      endHour,
      endMinute,
    );
    // Jika rentang melewati tengah malam dan waktu masih di malam hari, geser ke esok.
    if (startMinutes > endMinutes && requestedMinutes >= startMinutes) {
      targetDate = targetDate.add(const Duration(days: 1));
    }
    return targetDate;
  }

  static int? _toMinutes(String raw) {
    final parts = raw.trim().split(':');
    if (parts.length != 2) return null;
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    if (h == null || m == null || h < 0 || h > 23 || m < 0 || m > 59) {
      return null;
    }
    return h * 60 + m;
  }
}

/// Kontrak repository notifikasi (Domain Layer, pure Dart).
abstract interface class NotificationRepository {
  Future<void> initialize();
  Future<bool> hasNotificationPermission();
  Future<bool> requestNotificationPermission();
  Future<bool> requestExactAlarmPermission();
  Future<NotificationPreferences> getPreferences();
  Future<void> savePreferences(NotificationPreferences preferences);
  Future<List<NotificationItem>> getHistory({String? userId, int limit = 100});
  Future<void> schedule(NotificationItem item);
  Future<void> scheduleDaily({
    required String referenceId,
    required String userId,
    required String title,
    required String body,
    required NotificationType type,
    required int hour,
    required int minute,
  });
  Future<void> cancelByReference(String referenceId);
  Future<void> markAsRead(String id);
  Future<void> markAllAsRead(String userId);
  Future<void> deleteNotification(String id);
  Future<void> syncDeliveredStatuses(DateTime now);
}
