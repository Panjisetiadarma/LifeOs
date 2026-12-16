import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/goal/data/goal_repository_impl.dart';
import '../../features/goal/domain/goal_models.dart';
import '../../features/notification/data/local_notification_data_source.dart';
import '../../features/notification/data/notification_repository_impl.dart';
import '../../features/notification/domain/notification_models.dart';
import '../../features/schedule/data/schedule_repository_impl.dart';
import '../../features/schedule/domain/schedule_models.dart';
import '../../features/tracker/data/tracker_repository_impl.dart';
import '../../features/tracker/domain/tracker_models.dart';
import '../constants/app_constants.dart';
import '../database/app_database.dart';
import '../database/database_key_service.dart';

final databaseKeyServiceProvider = Provider<DatabaseKeyService>(
  (ref) => DatabaseKeyService(),
);

/// Di-override di `main.dart` setelah `AppDatabase.openEncrypted` selesai,
/// serta pada pengujian dengan `AppDatabase.forTesting`.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  throw UnimplementedError('appDatabaseProvider harus di-override di ProviderScope.');
});

/// ID pengguna aktif saat ini.
/// TODO(fariel): Hubungkan ke `AuthController` setelah modul Auth selesai.
final activeUserIdProvider = Provider<String>(
  (ref) => AppConstants.defaultLocalUserId,
);

final localNotificationDataSourceProvider =
    Provider<LocalNotificationDataSource>(
      (ref) => LocalNotificationDataSource(),
    );

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return NotificationRepositoryImpl(
    ref.watch(appDatabaseProvider),
    ref.watch(localNotificationDataSourceProvider),
  );
});

final scheduleRepositoryProvider = Provider<ScheduleRepository>((ref) {
  return ScheduleRepositoryImpl(ref.watch(appDatabaseProvider));
});

final goalRepositoryProvider = Provider<GoalRepository>((ref) {
  return GoalRepositoryImpl(ref.watch(appDatabaseProvider));
});

final trackerRepositoryProvider = Provider<TrackerRepository>((ref) {
  return TrackerRepositoryImpl(ref.watch(appDatabaseProvider));
});
