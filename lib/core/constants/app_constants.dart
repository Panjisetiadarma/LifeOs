/// Konstanta lintas modul LifeOS.
abstract final class AppConstants {
  /// Jumlah baris per halaman pada daftar tracker & transaksi (NFR-PERF-03).
  static const int pageSize = 50;

  /// Masa pemulihan tracker yang dihapus sebelum dihapus permanen (NFR-SAFE-05).
  static const int trackerTrashRetentionDays = 30;

  /// Batas aman ekspansi jadwal berulang bila tanggal berakhir tidak diisi.
  static const int maxRecurrenceOccurrences = 180;

  /// ID pengguna lokal sementara sebelum modul Auth (Fariel) terintegrasi.
  /// TODO(fariel): Ganti dengan `userId` aktif dari `AuthController`.
  static const String defaultLocalUserId =
      '00000000-0000-4000-8000-000000000001';

  /// Kunci penyimpanan di `app_settings`.
  static const String settingNotificationPrefs = 'notification_preferences';
  static const String settingTrackerSavedViewsPrefix = 'tracker_views_';
}

/// 13 rute utama sesuai `docs/PRD.md` Bagian 5.3 & SDD 5.10.
abstract final class AppRoutes {
  static const String onboarding = '/onboarding';
  static const String lock = '/lock';
  static const String dashboard = '/dashboard';
  static const String finance = '/finance';
  static const String financeForm = '/finance/form';
  static const String budget = '/budget';
  static const String schedule = '/schedule';
  static const String goal = '/goal';
  static const String tracker = '/tracker';
  static const String trackerBuilder = '/tracker/builder';
  static const String trackerDetail = '/tracker/:id';
  static const String report = '/report';
  static const String settings = '/settings';

  static String trackerDetailPath(String trackerId) => '/tracker/$trackerId';
  static String trackerBuilderPath({String? trackerId}) =>
      trackerId == null ? trackerBuilder : '$trackerBuilder?tracker_id=$trackerId';
  static const String settingsNotifications = '$settings?bagian=notifikasi';
}
