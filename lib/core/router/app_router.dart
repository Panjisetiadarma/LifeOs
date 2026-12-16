import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/goal/presentation/goal_page.dart';
import '../../features/notification/application/notification_controller.dart';
import '../../features/notification/presentation/notification_center_page.dart';
import '../../features/schedule/presentation/schedule_page.dart';
import '../../features/tracker/presentation/tracker_builder_page.dart';
import '../../features/tracker/presentation/tracker_detail_page.dart';
import '../../features/tracker/presentation/tracker_list_page.dart';
import '../constants/app_constants.dart';

/// Konfigurasi 13 rute utama LifeOS sesuai `docs/PRD.md` Bagian 5.3 & SDD 5.10.
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    // TODO(fariel): Arahkan ke `/onboarding` atau `/lock` setelah modul Auth selesai.
    initialLocation: AppRoutes.dashboard,
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (_, _) => const _ModulePlaceholderPage(
          title: 'Onboarding',
          code: 'FR-AUTH-01',
          owner: 'Fariel',
          description:
              'Alur onboarding 3 langkah dan pembuatan PIN 6 digit akan diimplementasikan pada modul Auth.',
        ),
      ),
      GoRoute(
        path: AppRoutes.lock,
        builder: (_, _) => const _ModulePlaceholderPage(
          title: 'Layar Kunci',
          code: 'FR-AUTH-02',
          owner: 'Fariel',
          description:
              'Verifikasi PIN 6 digit dan biometrik akan diimplementasikan pada modul Auth.',
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            _MainNavigationShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.dashboard,
                builder: (_, _) => const _DashboardPlaceholderPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.finance,
                builder: (_, _) => const _FinancePlaceholderPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.schedule,
                builder: (_, state) {
                  final raw = state.uri.queryParameters['tanggal'];
                  return SchedulePage(
                    initialDate: raw != null ? DateTime.tryParse(raw) : null,
                  );
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.tracker,
                builder: (_, _) => const TrackerListPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.goal,
                builder: (_, state) => GoalPage(
                  initialGoalId: state.uri.queryParameters['goal_id'],
                ),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.financeForm,
        builder: (_, _) => const _ModulePlaceholderPage(
          title: 'Formulir Transaksi',
          code: 'FR-FIN-01',
          owner: 'Panji (menunggu Dompet & Kategori — Naila)',
          description:
              'Formulir transaksi menunggu integrasi kontrak Dompet (F) dan Kategori/Anggaran (E).',
        ),
      ),
      GoRoute(
        path: AppRoutes.budget,
        builder: (_, _) => const _ModulePlaceholderPage(
          title: 'Anggaran & Kategori',
          code: 'FR-FIN-02',
          owner: 'Naila',
          description:
              'Pengelolaan kategori, plafon anggaran bulanan, dan BudgetGuard 80%/100%.',
        ),
      ),
      GoRoute(
        path: AppRoutes.report,
        builder: (_, _) => const _ModulePlaceholderPage(
          title: 'Laporan & Analitik',
          code: 'FR-FIN-04',
          owner: 'Fariel',
          description:
              'Laporan periodik, grafik komposisi keuangan, dan ekspor PDF/CSV.',
        ),
      ),
      // `/tracker/builder` wajib sebelum `/tracker/:id`.
      GoRoute(
        path: AppRoutes.trackerBuilder,
        builder: (_, state) => TrackerBuilderPage(
          trackerId: state.uri.queryParameters['tracker_id'],
        ),
      ),
      GoRoute(
        path: AppRoutes.trackerDetail,
        builder: (_, state) =>
            TrackerDetailPage(trackerId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (_, state) {
          final section = state.uri.queryParameters['bagian'];
          if (section == 'notifikasi') {
            return const NotificationCenterPage();
          }
          return const _SettingsPlaceholderPage();
        },
      ),
    ],
  );
});

class _MainNavigationShell extends ConsumerWidget {
  const _MainNavigationShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const _titles = [
    'LifeOS',
    'Keuangan',
    'Jadwal',
    'Custom Tracker',
    'Target',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifAsync = ref.watch(notificationControllerProvider);
    final unread = notifAsync.value?.unreadCount ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[navigationShell.currentIndex]),
        actions: [
          IconButton(
            tooltip: 'Notifikasi & Pengingat',
            icon: Badge.count(
              count: unread,
              isLabelVisible: unread > 0,
              child: const Icon(Icons.notifications_outlined),
            ),
            onPressed: () => context.push(AppRoutes.settingsNotifications),
          ),
          IconButton(
            tooltip: 'Pengaturan & Profil',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push(AppRoutes.settings),
          ),
        ],
      ),
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_balance_wallet_outlined),
            selectedIcon: Icon(Icons.account_balance_wallet),
            label: 'Keuangan',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon: Icon(Icons.calendar_today),
            label: 'Jadwal',
          ),
          NavigationDestination(
            icon: Icon(Icons.table_chart_outlined),
            selectedIcon: Icon(Icons.table_chart),
            label: 'Tracker',
          ),
          NavigationDestination(
            icon: Icon(Icons.flag_outlined),
            selectedIcon: Icon(Icons.flag),
            label: 'Target',
          ),
        ],
      ),
    );
  }
}

class _DashboardPlaceholderPage extends StatelessWidget {
  const _DashboardPlaceholderPage();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: scheme.surfaceContainerLow,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Dashboard Ringkasan', style: textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(
                  'Halaman ringkasan utama (FR-DASH-01) dikerjakan oleh Fariel dan akan menggabungkan data saldo, jadwal, target, dan tracker secara read-only.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text('Modul Aktif (Bagian Panji)', style: textTheme.titleMedium),
        const SizedBox(height: 8),
        _ShortcutTile(
          icon: Icons.calendar_today_outlined,
          title: 'Jadwal & Kegiatan Berulang (H)',
          subtitle: 'Harian, mingguan, kalender, pengingat & statistik durasi.',
          onTap: () => context.go(AppRoutes.schedule),
        ),
        const SizedBox(height: 8),
        _ShortcutTile(
          icon: Icons.flag_outlined,
          title: 'Target & Milestone (I)',
          subtitle: 'Target numerik, milestone, kebiasaan & sinkronisasi tracker.',
          onTap: () => context.go(AppRoutes.goal),
        ),
        const SizedBox(height: 8),
        _ShortcutTile(
          icon: Icons.table_chart_outlined,
          title: 'Custom Tracker (J)',
          subtitle: 'Builder 15 tipe kolom, 7 template, 4 tampilan & agregasi.',
          onTap: () => context.go(AppRoutes.tracker),
        ),
        const SizedBox(height: 8),
        _ShortcutTile(
          icon: Icons.notifications_outlined,
          title: 'Notifikasi & Pengingat (K)',
          subtitle: 'Riwayat, toggle per modul, ringkasan harian & mode DND.',
          onTap: () => context.push(AppRoutes.settingsNotifications),
        ),
      ],
    );
  }
}

class _FinancePlaceholderPage extends StatelessWidget {
  const _FinancePlaceholderPage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Manajemen Keuangan (Menunggu Integrasi)',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                const Text(
                  'CRUD Transaksi (D — Panji) bergantung pada modul Kategori & Anggaran (E — Naila) serta Multi-Dompet & Transfer (F — Naila). Tabel database-nya sudah disiapkan di core/database.',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        _ShortcutTile(
          icon: Icons.pie_chart_outline,
          title: 'Anggaran & Kategori (E)',
          subtitle: 'Penanggung jawab: Naila',
          onTap: () => context.push(AppRoutes.budget),
        ),
        const SizedBox(height: 8),
        _ShortcutTile(
          icon: Icons.analytics_outlined,
          title: 'Laporan & Analitik Keuangan (G)',
          subtitle: 'Penanggung jawab: Fariel',
          onTap: () => context.push(AppRoutes.report),
        ),
      ],
    );
  }
}

class _SettingsPlaceholderPage extends StatelessWidget {
  const _SettingsPlaceholderPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan & Profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _ShortcutTile(
            icon: Icons.notifications_outlined,
            title: 'Notifikasi & Pengingat (K)',
            subtitle: 'Riwayat, pengingat per modul, ringkasan & mode DND.',
            onTap: () => context.push(AppRoutes.settingsNotifications),
          ),
          const SizedBox(height: 12),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Menu Profil & Preferensi (B — FR-PROF-01) dikerjakan oleh Naila. Menu Keamanan PIN/Biometrik (A) dikerjakan oleh Fariel. Skema tabel users & app_settings sudah siap di core/database.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ModulePlaceholderPage extends StatelessWidget {
  const _ModulePlaceholderPage({
    required this.title,
    required this.code,
    required this.owner,
    required this.description,
  });

  final String title;
  final String code;
  final String owner;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.construction_outlined,
                size: 48,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: 12),
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 4),
              Text('$code • $owner', style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 12),
              Text(description, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShortcutTile extends StatelessWidget {
  const _ShortcutTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
