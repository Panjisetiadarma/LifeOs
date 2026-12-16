import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/database/app_database.dart';
import 'core/database/database_key_service.dart';
import 'core/di/providers.dart';
import 'core/theme/app_theme.dart';
import 'features/notification/data/local_notification_data_source.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    final keyService = DatabaseKeyService();
    final hexKey = await keyService.getOrCreateDatabaseKey();
    final database = await AppDatabase.openEncrypted(hexKey: hexKey);
    final notificationDataSource = LocalNotificationDataSource();
    await notificationDataSource.initialize();

    runApp(
      ProviderScope(
        overrides: [
          databaseKeyServiceProvider.overrideWithValue(keyService),
          appDatabaseProvider.overrideWithValue(database),
          localNotificationDataSourceProvider.overrideWithValue(
            notificationDataSource,
          ),
        ],
        child: const LifeOsApp(),
      ),
    );
  } catch (_) {
    // NFR-SAFE-07: Jangan tampilkan/log kunci atau detail sensitif DB.
    runApp(const _StartupErrorApp());
  }
}

class _StartupErrorApp extends StatelessWidget {
  const _StartupErrorApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightPlaceholder,
      darkTheme: AppTheme.darkPlaceholder,
      home: const Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.lock_outline, size: 48),
                  SizedBox(height: 12),
                  Text(
                    'Gagal membuka basis data terenkripsi.',
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Pastikan penyimpanan perangkat tersedia lalu buka ulang aplikasi.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
