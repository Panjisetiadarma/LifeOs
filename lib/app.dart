import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';

/// Root widget aplikasi LifeOS.
///
/// Pada fase setup awal (Fase 0), routing (`go_router`) dan provider global
/// (`flutter_riverpod`) belum dipasang sampai dependensi dan tema warna
/// dikonfirmasi lebih lanjut.
class LifeOsApp extends StatelessWidget {
  const LifeOsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LifeOS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightPlaceholder,
      darkTheme: AppTheme.darkPlaceholder,
      themeMode: ThemeMode.system,
      home: const _SetupPlaceholderPage(),
    );
  }
}

class _SetupPlaceholderPage extends StatelessWidget {
  const _SetupPlaceholderPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'LifeOS',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Kerangka proyek awal siap. Menunggu tema warna dan implementasi modul v1.0.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
