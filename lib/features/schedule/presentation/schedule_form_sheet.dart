import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../core/error/failures.dart';
import '../../../core/utils/date_formatters.dart';
import '../../../core/utils/id_generator.dart';
import '../application/schedule_controller.dart';
import '../domain/schedule_models.dart';

/// Formulir tambah / sunting jadwal kegiatan (FR-SCH-01, UC-05).
class ScheduleFormSheet extends ConsumerStatefulWidget {
  const ScheduleFormSheet({
    super.key,
    required this.initialDate,
    this.existing,
    this.editScope = RecurrenceEditScope.onlyThis,
  });

  final DateTime initialDate;
  final Schedule? existing;
  final RecurrenceEditScope editScope;

  @override
  ConsumerState<ScheduleFormSheet> createState() => _ScheduleFormSheetState();
}

class _ScheduleFormSheetState extends ConsumerState<ScheduleFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _locationCtrl;
  late final TextEditingController _notesCtrl;

  late ScheduleCategory _category;
  late SchedulePriority _priority;
  late DateTime _date;
  late TimeOfDay _startTime;
  late TimeOfDay _endTime;
  late RecurrencePattern _recurrence;
  late Set<int> _recurrenceDays;
  DateTime? _repeatUntil;
  late int _reminderMinutes;
  String? _timeError;
  bool _saving = false;

  static const _reminderOptions = [0, 15, 30, 60];

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _titleCtrl = TextEditingController(text: e?.title ?? '');
    _locationCtrl = TextEditingController(text: e?.location ?? '');
    _notesCtrl = TextEditingController(text: e?.notes ?? '');
    _category = e?.category ?? ScheduleCategory.kuliah;
    _priority = e?.priority ?? SchedulePriority.sedang;
    _date = e != null ? AppDateUtils.dateOnly(e.startTime) : widget.initialDate;
    final defaultStart = e != null
        ? TimeOfDay(hour: e.startTime.hour, minute: e.startTime.minute)
        : const TimeOfDay(hour: 8, minute: 0);
    _startTime = defaultStart;
    _endTime = e != null
        ? TimeOfDay(hour: e.endTime.hour, minute: e.endTime.minute)
        : TimeOfDay(
            hour: (defaultStart.hour + 1) % 24,
            minute: defaultStart.minute,
          );
    _recurrence = e?.recurrence ?? RecurrencePattern.sekali;
    _recurrenceDays = e != null && e.recurrenceDays.isNotEmpty
        ? e.recurrenceDays.toSet()
        : {_date.weekday};
    _repeatUntil = e?.repeatUntil;
    _reminderMinutes = e?.reminderMinutes ?? 15;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _locationCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _timeError = null);
    if (!_formKey.currentState!.validate()) return;

    final start = DateTime(
      _date.year,
      _date.month,
      _date.day,
      _startTime.hour,
      _startTime.minute,
    );
    final end = DateTime(
      _date.year,
      _date.month,
      _date.day,
      _endTime.hour,
      _endTime.minute,
    );
    final duration = end.difference(start).inMinutes;
    final now = DateTime.now();
    final userId = ref.read(activeUserIdProvider);

    final candidate = Schedule(
      id: widget.existing?.id ?? IdGenerator.uuidV4(),
      userId: userId,
      title: _titleCtrl.text.trim(),
      category: _category,
      startTime: start,
      endTime: end,
      durationMinutes: duration,
      location: _locationCtrl.text.trim().isEmpty
          ? null
          : _locationCtrl.text.trim(),
      notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
      priority: _priority,
      recurrence: _recurrence,
      recurrenceDays: _recurrence == RecurrencePattern.mingguan
          ? (_recurrenceDays.toList()..sort())
          : const [],
      repeatUntil: _recurrence.isRecurring ? _repeatUntil : null,
      reminderMinutes: _reminderMinutes,
      status: widget.existing?.status ?? ScheduleStatus.aktif,
      seriesId: widget.existing?.seriesId,
      createdAt: widget.existing?.createdAt ?? now,
      updatedAt: now,
    );

    final errors = ScheduleValidator.validate(candidate);
    if (errors.isNotEmpty) {
      setState(() {
        _timeError = errors['duration'] ??
            errors['recurrenceDays'] ??
            errors['repeatUntil'] ??
            errors.values.first;
      });
      return;
    }

    setState(() => _saving = true);
    try {
      final ctrl = ref.read(scheduleControllerProvider.notifier);
      if (widget.existing == null) {
        await ctrl.saveNew(candidate);
      } else {
        await ctrl.updateSchedule(
          candidate,
          scope: widget.editScope,
          originalSeriesId: widget.existing!.seriesId,
        );
      }
      if (mounted) Navigator.of(context).pop(true);
    } on ValidationFailure catch (f) {
      setState(() => _timeError = f.message);
    } catch (_) {
      setState(() => _timeError = 'Gagal menyimpan jadwal. Silakan coba lagi.');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;
    final showRecurrenceFields =
        !isEdit || widget.editScope == RecurrenceEditScope.entireSeries;
    final scheme = Theme.of(context).colorScheme;
    final viewInsets = MediaQuery.of(context).viewInsets;

    return Padding(
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
      child: DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollCtrl) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      isEdit ? 'Ubah Jadwal' : 'Tambah Jadwal',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Tutup',
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: Form(
                key: _formKey,
                child: ListView(
                  controller: scrollCtrl,
                  padding: const EdgeInsets.all(16),
                  children: [
                    TextFormField(
                      controller: _titleCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Judul Kegiatan *',
                        hintText: 'Mis. Kuliah Pemrograman Mobile',
                      ),
                      maxLength: 120,
                      textInputAction: TextInputAction.next,
                      validator: (v) =>
                          v == null || v.trim().isEmpty
                              ? 'Judul kegiatan wajib diisi.'
                              : null,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<ScheduleCategory>(
                      initialValue: _category,
                      decoration: const InputDecoration(labelText: 'Kategori'),
                      items: ScheduleCategory.values
                          .map(
                            (c) =>
                                DropdownMenuItem(value: c, child: Text(c.label)),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _category = v);
                      },
                    ),
                    const SizedBox(height: 12),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.calendar_today_outlined),
                      title: const Text('Tanggal'),
                      subtitle: Text(AppDateUtils.formatFullDate(_date)),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _date,
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) {
                          setState(() {
                            _date = AppDateUtils.dateOnly(picked);
                            if (_recurrenceDays.isEmpty) {
                              _recurrenceDays.add(_date.weekday);
                            }
                          });
                        }
                      },
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.access_time),
                            label: Text(
                              'Mulai ${_startTime.format(context)}',
                            ),
                            onPressed: () async {
                              final picked = await showTimePicker(
                                context: context,
                                initialTime: _startTime,
                              );
                              if (picked != null) {
                                setState(() {
                                  _startTime = picked;
                                  final startMin =
                                      picked.hour * 60 + picked.minute;
                                  final endMin =
                                      _endTime.hour * 60 + _endTime.minute;
                                  if (endMin <= startMin && picked.hour < 23) {
                                    _endTime = TimeOfDay(
                                      hour: picked.hour + 1,
                                      minute: picked.minute,
                                    );
                                  }
                                });
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.access_time_filled),
                            label: Text(
                              'Selesai ${_endTime.format(context)}',
                            ),
                            onPressed: () async {
                              final picked = await showTimePicker(
                                context: context,
                                initialTime: _endTime,
                              );
                              if (picked != null) {
                                setState(() => _endTime = picked);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    if (_timeError != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        _timeError!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.error,
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    Text('Prioritas', style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 8),
                    SegmentedButton<SchedulePriority>(
                      segments: SchedulePriority.values
                          .map((p) => ButtonSegment(value: p, label: Text(p.label)))
                          .toList(),
                      selected: {_priority},
                      onSelectionChanged: (s) =>
                          setState(() => _priority = s.first),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<int>(
                      initialValue: _reminderOptions.contains(_reminderMinutes)
                          ? _reminderMinutes
                          : 15,
                      decoration: const InputDecoration(
                        labelText: 'Pengingat',
                      ),
                      items: const [
                        DropdownMenuItem(value: 0, child: Text('Tanpa pengingat')),
                        DropdownMenuItem(value: 15, child: Text('15 menit sebelum')),
                        DropdownMenuItem(value: 30, child: Text('30 menit sebelum')),
                        DropdownMenuItem(value: 60, child: Text('1 jam sebelum')),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _reminderMinutes = v);
                      },
                    ),
                    if (showRecurrenceFields) ...[
                      const SizedBox(height: 16),
                      DropdownButtonFormField<RecurrencePattern>(
                        initialValue: _recurrence,
                        decoration: const InputDecoration(
                          labelText: 'Pola Pengulangan',
                        ),
                        items: RecurrencePattern.values
                            .map(
                              (r) => DropdownMenuItem(
                                value: r,
                                child: Text(r.label),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _recurrence = v);
                        },
                      ),
                      if (_recurrence == RecurrencePattern.mingguan) ...[
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (var day = 1; day <= 7; day++)
                              FilterChip(
                                label: Text(AppDateUtils.dayShortName(day)),
                                selected: _recurrenceDays.contains(day),
                                onSelected: (selected) {
                                  setState(() {
                                    if (selected) {
                                      _recurrenceDays.add(day);
                                    } else if (_recurrenceDays.length > 1) {
                                      _recurrenceDays.remove(day);
                                    }
                                  });
                                },
                              ),
                          ],
                        ),
                      ],
                      if (_recurrence.isRecurring) ...[
                        const SizedBox(height: 8),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.event_repeat),
                          title: const Text('Berakhir Pada (Opsional)'),
                          subtitle: Text(
                            _repeatUntil == null
                                ? 'Default 12 minggu ke depan'
                                : AppDateUtils.formatDate(_repeatUntil!),
                          ),
                          trailing: _repeatUntil != null
                              ? IconButton(
                                  tooltip: 'Hapus tanggal berakhir',
                                  icon: const Icon(Icons.clear),
                                  onPressed: () =>
                                      setState(() => _repeatUntil = null),
                                )
                              : const Icon(Icons.chevron_right),
                          onTap: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: _repeatUntil ??
                                  _date.add(const Duration(days: 30)),
                              firstDate: _date,
                              lastDate: DateTime(2100),
                            );
                            if (picked != null) {
                              setState(
                                () => _repeatUntil = AppDateUtils.dateOnly(picked),
                              );
                            }
                          },
                        ),
                      ],
                    ],
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _locationCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Lokasi (Opsional)',
                        hintText: 'Mis. Ruang R301 / Lapangan',
                      ),
                      maxLength: 120,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _notesCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Catatan (Opsional)',
                      ),
                      maxLines: 3,
                      maxLength: 255,
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: _saving ? null : _submit,
                      child: _saving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(isEdit ? 'Simpan Perubahan' : 'Simpan Jadwal'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
