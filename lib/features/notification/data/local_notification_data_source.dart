import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Pembungkus aman untuk `flutter_local_notifications` (FR-NOTIF-01, SDD 6.7).
///
/// Menangani inisialisasi, izin Android 13+/14+, mode `exactAllowWhileIdle`
/// dengan fallback `inexactAllowWhileIdle` bila izin alarm presisi belum aktif,
/// dan menjadi no-op aman pada platform desktop/test yang tidak mendukung.
class LocalNotificationDataSource {
  LocalNotificationDataSource({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  static const String _channelId = 'lifeos_reminders';
  static const String _channelName = 'Pengingat LifeOS';
  static const String _channelDesc =
      'Notifikasi jadwal, pengisian tracker, anggaran, dan target.';

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  bool get _isSupportedMobile => !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  Future<void> initialize() async {
    if (_initialized) return;
    _initTimeZone();
    if (!_isSupportedMobile) {
      _initialized = true;
      return;
    }

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
    );

    try {
      await _plugin.initialize(settings: settings);
    } catch (_) {
      // Abaikan galat inisialisasi plugin pada environment tanpa binding Android.
    }
    _initialized = true;
  }

  void _initTimeZone() {
    tz_data.initializeTimeZones();
    final offset = DateTime.now().timeZoneOffset;
    String? preferred;
    if (offset == const Duration(hours: 7)) {
      preferred = 'Asia/Jakarta';
    } else if (offset == const Duration(hours: 8)) {
      preferred = 'Asia/Makassar';
    } else if (offset == const Duration(hours: 9)) {
      preferred = 'Asia/Jayapura';
    }
    if (preferred != null) {
      try {
        tz.setLocalLocation(tz.getLocation(preferred));
        return;
      } catch (_) {}
    }
    for (final location in tz.timeZoneDatabase.locations.values) {
      if (location.currentTimeZone.offset == offset) {
        tz.setLocalLocation(location);
        return;
      }
    }
    tz.setLocalLocation(tz.UTC);
  }

  Future<bool> hasPermission() async {
    if (!_isSupportedMobile) return true;
    await initialize();
    if (Platform.isAndroid) {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      try {
        return await android?.areNotificationsEnabled() ?? false;
      } catch (_) {
        return false;
      }
    }
    return true;
  }

  Future<bool> requestPermission() async {
    if (!_isSupportedMobile) return true;
    await initialize();
    if (Platform.isAndroid) {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      try {
        return await android?.requestNotificationsPermission() ?? false;
      } catch (_) {
        return false;
      }
    }
    if (Platform.isIOS) {
      final ios = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      try {
        return await ios?.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            ) ??
            false;
      } catch (_) {
        return false;
      }
    }
    return false;
  }

  Future<bool> requestExactAlarmPermission() async {
    if (kIsWeb || !Platform.isAndroid) return true;
    await initialize();
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    try {
      return await android?.requestExactAlarmsPermission() ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<AndroidScheduleMode> _resolveScheduleMode() async {
    if (kIsWeb || !Platform.isAndroid) {
      return AndroidScheduleMode.exactAllowWhileIdle;
    }
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    try {
      final canExact = await android?.canScheduleExactNotifications() ?? false;
      return canExact
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle;
    } catch (_) {
      return AndroidScheduleMode.inexactAllowWhileIdle;
    }
  }

  NotificationDetails get _details => const NotificationDetails(
    android: AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: _channelDesc,
      importance: Importance.high,
      priority: Priority.high,
    ),
    iOS: DarwinNotificationDetails(),
  );

  Future<void> scheduleOneShot({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledAt,
    String? payload,
  }) async {
    if (!_isSupportedMobile) return;
    await initialize();
    if (!scheduledAt.isAfter(DateTime.now())) return;
    final tzDate = tz.TZDateTime.from(scheduledAt, tz.local);
    final mode = await _resolveScheduleMode();
    try {
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: tzDate,
        notificationDetails: _details,
        androidScheduleMode: mode,
        payload: payload,
      );
    } catch (_) {
      // Hindari crash bila izin/alarm OS ditolak saat runtime.
    }
  }

  Future<void> scheduleDaily({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
    String? payload,
  }) async {
    if (!_isSupportedMobile) return;
    await initialize();
    final now = tz.TZDateTime.now(tz.local);
    var next = tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    if (!next.isAfter(now)) {
      next = next.add(const Duration(days: 1));
    }
    final mode = await _resolveScheduleMode();
    try {
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: next,
        notificationDetails: _details,
        androidScheduleMode: mode,
        payload: payload,
        matchDateTimeComponents: DateTimeComponents.time,
      );
    } catch (_) {}
  }

  Future<void> cancel(int id) async {
    if (!_isSupportedMobile) return;
    await initialize();
    try {
      await _plugin.cancel(id: id);
    } catch (_) {}
  }
}
