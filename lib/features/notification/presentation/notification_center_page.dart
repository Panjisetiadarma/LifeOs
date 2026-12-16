import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/date_formatters.dart';
import '../application/notification_controller.dart';
import '../domain/notification_models.dart';

/// Pusat notifikasi: Riwayat pengingat & Pengaturan (FR-NOTIF-01).
class NotificationCenterPage extends ConsumerWidget {
  const NotificationCenterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stateAsync = ref.watch(notificationControllerProvider);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Notifikasi & Pengingat'),
          actions: [
            if (stateAsync.value != null && stateAsync.value!.unreadCount > 0)
              IconButton(
                tooltip: 'Tandai semua dibaca',
                icon: const Icon(Icons.done_all),
                onPressed: () => ref
                    .read(notificationControllerProvider.notifier)
                    .markAllAsRead(),
              ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Riwayat'),
              Tab(text: 'Pengaturan'),
            ],
          ),
        ),
        body: stateAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 40),
                  const SizedBox(height: 12),
                  const Text(
                    'Gagal memuat data notifikasi.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => ref
                        .read(notificationControllerProvider.notifier)
                        .refresh(),
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            ),
          ),
          data: (data) => TabBarView(
            children: [
              _HistoryTab(state: data),
              _SettingsTab(preferences: data.preferences),
            ],
          ),
        ),
      ),
    );
  }
}

class _HistoryTab extends ConsumerWidget {
  const _HistoryTab({required this.state});

  final NotificationCenterState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return RefreshIndicator(
      onRefresh: () =>
          ref.read(notificationControllerProvider.notifier).refresh(),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (!state.hasPermission) ...[
            Card(
              color: scheme.secondaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.notifications_off_outlined,
                          color: scheme.onSecondaryContainer,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Izin notifikasi belum aktif',
                            style: textTheme.titleSmall?.copyWith(
                              color: scheme.onSecondaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Aktifkan izin agar pengingat jadwal, pengisian tracker, dan tenggat target muncul tepat waktu.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: scheme.onSecondaryContainer,
                      ),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.tonal(
                      onPressed: () => ref
                          .read(notificationControllerProvider.notifier)
                          .requestPermission(),
                      child: const Text('Aktifkan Izin Notifikasi'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
          if (state.history.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 64),
              child: Column(
                children: [
                  Icon(
                    Icons.notifications_none,
                    size: 56,
                    color: scheme.onSurfaceVariant,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Belum ada riwayat notifikasi',
                    style: textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Pengingat dari jadwal, tracker, target, dan ringkasan harian akan tampil di sini.',
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            )
          else
            for (final item in state.history) ...[
              Card(
                color: item.status == NotificationStatus.terkirim
                    ? scheme.surfaceContainerHigh
                    : scheme.surfaceContainerLow,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: scheme.primaryContainer,
                    foregroundColor: scheme.onPrimaryContainer,
                    child: Icon(_iconForType(item.type)),
                  ),
                  title: Text(item.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(item.body),
                      const SizedBox(height: 6),
                      Text(
                        '${item.type.label} • ${AppDateUtils.formatDateTime(item.scheduledAt)} • ${item.status.label}',
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  trailing: IconButton(
                    tooltip: 'Hapus notifikasi',
                    icon: const Icon(Icons.close),
                    onPressed: () => ref
                        .read(notificationControllerProvider.notifier)
                        .deleteItem(item.id),
                  ),
                  onTap: item.isRead
                      ? null
                      : () => ref
                          .read(notificationControllerProvider.notifier)
                          .markAsRead(item.id),
                ),
              ),
              const SizedBox(height: 8),
            ],
        ],
      ),
    );
  }

  IconData _iconForType(NotificationType type) {
    return switch (type) {
      NotificationType.jadwal => Icons.event_outlined,
      NotificationType.tracker => Icons.table_chart_outlined,
      NotificationType.anggaran => Icons.account_balance_wallet_outlined,
      NotificationType.target => Icons.flag_outlined,
      NotificationType.ringkasan => Icons.wb_sunny_outlined,
    };
  }
}

class _SettingsTab extends ConsumerWidget {
  const _SettingsTab({required this.preferences});

  final NotificationPreferences preferences;

  Future<void> _pickTime(
    BuildContext context,
    String current,
    ValueChanged<String> onPicked,
  ) async {
    final parsed = AppDateUtils.parseHourMinute(current);
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: parsed?.hour ?? 8,
        minute: parsed?.minute ?? 0,
      ),
    );
    if (picked != null) {
      onPicked(
        '${AppDateUtils.twoDigits(picked.hour)}:${AppDateUtils.twoDigits(picked.minute)}',
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(notificationControllerProvider.notifier);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Pengingat per Modul', style: textTheme.titleMedium),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Pengingat Jadwal'),
                subtitle: const Text('Notifikasi 15/30/60 menit sebelum mulai.'),
                value: preferences.jadwalEnabled,
                onChanged: (v) => notifier.updatePreferences(
                  preferences.copyWith(jadwalEnabled: v),
                ),
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Pengingat Custom Tracker'),
                subtitle: const Text('Sesuai jam pengingat masing-masing tracker.'),
                value: preferences.trackerEnabled,
                onChanged: (v) => notifier.updatePreferences(
                  preferences.copyWith(trackerEnabled: v),
                ),
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Peringatan Anggaran'),
                subtitle: const Text('Ambang pemakaian 80% dan 100%.'),
                value: preferences.anggaranEnabled,
                onChanged: (v) => notifier.updatePreferences(
                  preferences.copyWith(anggaranEnabled: v),
                ),
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Pengingat Tenggat Target'),
                subtitle: const Text('Aktif bila mendekati tenggat & capaian < 50%.'),
                value: preferences.targetEnabled,
                onChanged: (v) => notifier.updatePreferences(
                  preferences.copyWith(targetEnabled: v),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text('Ringkasan Harian', style: textTheme.titleMedium),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Ringkasan Pagi'),
                subtitle: Text('Agenda hari ini & sisa anggaran (${preferences.morningTime}).'),
                value: preferences.morningSummaryEnabled,
                onChanged: (v) => notifier.updatePreferences(
                  preferences.copyWith(morningSummaryEnabled: v),
                ),
              ),
              if (preferences.morningSummaryEnabled)
                ListTile(
                  leading: const Icon(Icons.schedule),
                  title: const Text('Jam Ringkasan Pagi'),
                  trailing: Text(preferences.morningTime),
                  onTap: () => _pickTime(
                    context,
                    preferences.morningTime,
                    (v) => notifier.updatePreferences(
                      preferences.copyWith(morningTime: v),
                    ),
                  ),
                ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Ringkasan Malam'),
                subtitle: Text('Capaian tracker & pengeluaran hari ini (${preferences.eveningTime}).'),
                value: preferences.eveningSummaryEnabled,
                onChanged: (v) => notifier.updatePreferences(
                  preferences.copyWith(eveningSummaryEnabled: v),
                ),
              ),
              if (preferences.eveningSummaryEnabled)
                ListTile(
                  leading: const Icon(Icons.schedule),
                  title: const Text('Jam Ringkasan Malam'),
                  trailing: Text(preferences.eveningTime),
                  onTap: () => _pickTime(
                    context,
                    preferences.eveningTime,
                    (v) => notifier.updatePreferences(
                      preferences.copyWith(eveningTime: v),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text('Mode Jangan Ganggu (DND)', style: textTheme.titleMedium),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Aktifkan Jam Tenang'),
                subtitle: const Text(
                  'Menunda notifikasi non-kritis (anggaran/target/ringkasan) hingga jam tenang berakhir. Pengingat jadwal tetap diterbitkan.',
                ),
                value: preferences.dndEnabled,
                onChanged: (v) => notifier.updatePreferences(
                  preferences.copyWith(dndEnabled: v),
                ),
              ),
              if (preferences.dndEnabled) ...[
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.bedtime_outlined),
                  title: const Text('Mulai'),
                  trailing: Text(preferences.dndStart),
                  onTap: () => _pickTime(
                    context,
                    preferences.dndStart,
                    (v) => notifier.updatePreferences(
                      preferences.copyWith(dndStart: v),
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.wb_twilight_outlined),
                  title: const Text('Berakhir'),
                  trailing: Text(preferences.dndEnd),
                  onTap: () => _pickTime(
                    context,
                    preferences.dndEnd,
                    (v) => notifier.updatePreferences(
                      preferences.copyWith(dndEnd: v),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Tips: Bila pengingat terasa terlambat, pastikan optimasi baterai perangkat mengizinkan LifeOS berjalan di latar belakang.',
          style: textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
      ],
    );
  }
}
