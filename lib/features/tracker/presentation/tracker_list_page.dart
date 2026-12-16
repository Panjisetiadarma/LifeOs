import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/utils/app_icons.dart';
import '../../../core/utils/date_formatters.dart';
import '../application/tracker_controller.dart';
import '../domain/tracker_models.dart';
import 'tracker_record_form_page.dart';

/// Daftar Custom Tracker + Template Siap Pakai + Sampah 30 Hari (`/tracker`).
class TrackerListPage extends ConsumerWidget {
  const TrackerListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stateAsync = ref.watch(trackerListControllerProvider);
    final ctrl = ref.read(trackerListControllerProvider.notifier);

    return Scaffold(
      body: stateAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 40),
              const SizedBox(height: 12),
              const Text('Gagal memuat daftar tracker.'),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: ctrl.refresh,
                child: const Text('Muat Ulang'),
              ),
            ],
          ),
        ),
        data: (state) {
          final scheme = Theme.of(context).colorScheme;
          final textTheme = Theme.of(context).textTheme;

          return RefreshIndicator(
            onRefresh: ctrl.refresh,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Template Siap Pakai',
                        style: textTheme.titleMedium,
                      ),
                    ),
                    if (state.trash.isNotEmpty)
                      TextButton.icon(
                        onPressed: () => _showTrashSheet(context, ref, state.trash),
                        icon: const Icon(Icons.delete_outline),
                        label: Text('Sampah (${state.trash.length})'),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 108,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: TrackerTemplates.defaults.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final tpl = TrackerTemplates.defaults[index];
                      return SizedBox(
                        width: 152,
                        child: Card(
                          color: scheme.surfaceContainerLow,
                          child: InkWell(
                            onTap: () async {
                              final id = await ctrl.createFromTemplate(tpl);
                              if (context.mounted) {
                                context.push(AppRoutes.trackerDetailPath(id));
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    AppIcons.fromName(tpl.iconName),
                                    color: scheme.primary,
                                  ),
                                  const Spacer(),
                                  Text(
                                    tpl.name,
                                    style: textTheme.titleSmall,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    '${tpl.fields.length} kolom • ${tpl.frequency.label}',
                                    style: textTheme.bodySmall?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Tracker Saya (${state.trackers.length})',
                  style: textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                if (state.trackers.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(
                            Icons.table_chart_outlined,
                            size: 48,
                            color: scheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Belum ada Custom Tracker',
                            style: textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Pilih salah satu template di atas atau buat tabel pencatatan sendiri sesuai kebutuhanmu.',
                            textAlign: TextAlign.center,
                            style: textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            onPressed: () =>
                                context.push(AppRoutes.trackerBuilderPath()),
                            icon: const Icon(Icons.add),
                            label: const Text('Buat Tracker Baru'),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  for (final tracker in state.trackers) ...[
                    _TrackerCard(tracker: tracker),
                    const SizedBox(height: 10),
                  ],
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.trackerBuilderPath()),
        icon: const Icon(Icons.add),
        label: const Text('Buat Tracker'),
      ),
    );
  }

  void _showTrashSheet(
    BuildContext context,
    WidgetRef ref,
    List<Tracker> trash,
  ) {
    final ctrl = ref.read(trackerListControllerProvider.notifier);
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sampah Tracker (Pemulihan 30 Hari)',
              style: Theme.of(ctx).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            for (final t in trash)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(AppIcons.fromName(t.iconName)),
                title: Text(t.name),
                subtitle: Text(
                  '${t.recordCount} catatan • dihapus ${t.deletedAt != null ? AppDateUtils.formatDate(t.deletedAt!) : ''}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Pulihkan',
                      icon: const Icon(Icons.restore),
                      onPressed: () async {
                        await ctrl.restore(t.id);
                        if (ctx.mounted) Navigator.of(ctx).pop();
                      },
                    ),
                    IconButton(
                      tooltip: 'Hapus permanen',
                      icon: Icon(
                        Icons.delete_forever_outlined,
                        color: Theme.of(ctx).colorScheme.error,
                      ),
                      onPressed: () async {
                        await ctrl.permanentlyDelete(t.id);
                        if (ctx.mounted) Navigator.of(ctx).pop();
                      },
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TrackerCard extends ConsumerWidget {
  const _TrackerCard({required this.tracker});

  final Tracker tracker;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: InkWell(
        onTap: () => context.push(AppRoutes.trackerDetailPath(tracker.id)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: scheme.primaryContainer,
                foregroundColor: scheme.onPrimaryContainer,
                child: Icon(AppIcons.fromName(tracker.iconName)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tracker.name,
                      style: textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${tracker.recordCount} catatan • ${tracker.fields.length} kolom • ${tracker.frequency.label}',
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 10,
                      children: [
                        if (tracker.currentStreak > 0)
                          Text(
                            'Streak ${tracker.currentStreak} hari',
                            style: textTheme.labelSmall?.copyWith(
                              color: scheme.primary,
                            ),
                          ),
                        if (tracker.lastRecordAt != null)
                          Text(
                            'Terakhir ${AppDateUtils.formatShortDate(tracker.lastRecordAt!)}',
                            style: textTheme.labelSmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton.filledTonal(
                tooltip: 'Tambah catatan cepat',
                icon: const Icon(Icons.add),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        TrackerRecordFormPage(trackerId: tracker.id),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Dialog konfirmasi ganda sebelum menghapus tracker yang masih punya record
/// (NFR-SAFE-05).
Future<bool> confirmDeleteTracker(BuildContext context, Tracker tracker) async {
  final first = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Hapus Tracker?'),
      content: Text(
        tracker.recordCount > 0
            ? 'Tracker "${tracker.name}" masih memiliki ${tracker.recordCount} catatan. Tracker akan dipindahkan ke Sampah dan dapat dipulihkan dalam 30 hari.'
            : 'Tracker "${tracker.name}" akan dipindahkan ke Sampah.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          child: const Text('Lanjutkan'),
        ),
      ],
    ),
  );
  if (first != true) return false;
  if (tracker.recordCount == 0 || !context.mounted) return first == true;

  // Konfirmasi kedua wajib untuk tracker berisi record.
  final second = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Konfirmasi Penghapusan'),
      content: Text(
        'Apakah Anda yakin ingin menghapus "${tracker.name}" beserta ${tracker.recordCount} catatannya ke Sampah? Setelah 30 hari data akan dihapus permanen.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: const Text('Batal'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: Theme.of(ctx).colorScheme.error,
            foregroundColor: Theme.of(ctx).colorScheme.onError,
          ),
          onPressed: () => Navigator.of(ctx).pop(true),
          child: const Text('Ya, Hapus Tracker'),
        ),
      ],
    ),
  );
  return second == true;
}
