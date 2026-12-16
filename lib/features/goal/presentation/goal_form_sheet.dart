import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../core/error/failures.dart';
import '../../../core/utils/date_formatters.dart';
import '../../../core/utils/id_generator.dart';
import '../../tracker/application/tracker_controller.dart';
import '../application/goal_controller.dart';
import '../domain/goal_models.dart';

/// Formulir tambah / sunting target (FR-GOAL-01).
class GoalFormSheet extends ConsumerStatefulWidget {
  const GoalFormSheet({super.key, this.existing});

  final Goal? existing;

  @override
  ConsumerState<GoalFormSheet> createState() => _GoalFormSheetState();
}

class _GoalFormSheetState extends ConsumerState<GoalFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _initialCtrl;
  late final TextEditingController _targetCtrl;
  late final TextEditingController _unitCtrl;
  final TextEditingController _milestoneInputCtrl = TextEditingController();

  late GoalCategory _category;
  late GoalType _type;
  late GoalProgressSource _source;
  late DateTime _startDate;
  DateTime? _deadline;
  String? _referenceId;
  String? _referenceFieldId;
  late List<GoalMilestone> _milestones;
  String? _formError;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _titleCtrl = TextEditingController(text: e?.title ?? '');
    _descCtrl = TextEditingController(text: e?.description ?? '');
    _initialCtrl = TextEditingController(
      text: e != null ? e.initialValue.toString() : '0',
    );
    _targetCtrl = TextEditingController(
      text: e != null ? e.targetValue.toString() : '',
    );
    _unitCtrl = TextEditingController(text: e?.unit ?? '');
    _category = e?.category ?? GoalCategory.pribadi;
    _type = e?.type ?? GoalType.numerik;
    _source = e?.progressSource ?? GoalProgressSource.manual;
    _startDate = e?.startDate ?? AppDateUtils.dateOnly(DateTime.now());
    _deadline = e?.deadline;
    _referenceId = e?.referenceId;
    _referenceFieldId = e?.referenceFieldId;
    _milestones = List<GoalMilestone>.from(e?.milestones ?? const []);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _initialCtrl.dispose();
    _targetCtrl.dispose();
    _unitCtrl.dispose();
    _milestoneInputCtrl.dispose();
    super.dispose();
  }

  void _addMilestone() {
    final text = _milestoneInputCtrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _milestones.add(GoalMilestone(id: IdGenerator.uuidV4(), title: text));
      _milestoneInputCtrl.clear();
    });
  }

  Future<void> _submit() async {
    setState(() => _formError = null);
    if (!_formKey.currentState!.validate()) return;

    final initial = double.tryParse(_initialCtrl.text.replaceAll(',', '.')) ?? 0;
    final target = double.tryParse(_targetCtrl.text.replaceAll(',', '.')) ?? 0;
    final now = DateTime.now();
    final userId = ref.read(activeUserIdProvider);

    final candidate = Goal(
      id: widget.existing?.id ?? IdGenerator.uuidV4(),
      userId: userId,
      title: _titleCtrl.text.trim(),
      description:
          _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
      category: _category,
      type: _type,
      initialValue: _type == GoalType.numerik ? initial : 0,
      targetValue: _type == GoalType.milestone
          ? (_milestones.isEmpty ? 1 : _milestones.length.toDouble())
          : target,
      currentValue: widget.existing?.currentValue ??
          (_type == GoalType.numerik ? initial : 0),
      unit: _type == GoalType.kebiasaan
          ? (_unitCtrl.text.trim().isEmpty ? 'hari' : _unitCtrl.text.trim())
          : _unitCtrl.text.trim(),
      startDate: _startDate,
      deadline: _deadline,
      progressSource: _type == GoalType.milestone
          ? GoalProgressSource.manual
          : _source,
      referenceId: _source == GoalProgressSource.tracker ? _referenceId : null,
      referenceFieldId:
          _source == GoalProgressSource.tracker ? _referenceFieldId : null,
      milestones: _type == GoalType.milestone ? _milestones : const [],
      habitDates: widget.existing?.habitDates ?? const [],
      status: widget.existing?.status ?? GoalStatus.aktif,
      completedAt: widget.existing?.completedAt,
      createdAt: widget.existing?.createdAt ?? now,
      updatedAt: now,
    );

    final errors = GoalValidator.validate(candidate);
    if (errors.isNotEmpty) {
      setState(() => _formError = errors.values.first);
      return;
    }

    setState(() => _saving = true);
    try {
      final newlyCompleted =
          await ref.read(goalControllerProvider.notifier).saveGoal(candidate);
      if (mounted) Navigator.of(context).pop(newlyCompleted);
    } on ValidationFailure catch (f) {
      setState(() => _formError = f.message);
    } catch (_) {
      setState(() => _formError = 'Gagal menyimpan target.');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;
    final trackersAsync = ref.watch(trackerListControllerProvider);
    final trackers = trackersAsync.value?.trackers ?? const [];
    final selectedTracker =
        trackers.where((t) => t.id == _referenceId).firstOrNull;
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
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
                      isEdit ? 'Ubah Target' : 'Buat Target Baru',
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
                        labelText: 'Judul Target *',
                        hintText: 'Mis. Dana Darurat / Baca 12 Buku',
                      ),
                      maxLength: 120,
                      validator: (v) => v == null || v.trim().isEmpty
                          ? 'Judul target wajib diisi.'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _descCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Deskripsi (Opsional)',
                      ),
                      maxLines: 2,
                      maxLength: 500,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<GoalCategory>(
                      initialValue: _category,
                      decoration: const InputDecoration(labelText: 'Kategori'),
                      items: GoalCategory.values
                          .map(
                            (c) =>
                                DropdownMenuItem(value: c, child: Text(c.label)),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _category = v);
                      },
                    ),
                    const SizedBox(height: 16),
                    Text('Tipe Target', style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 8),
                    SegmentedButton<GoalType>(
                      showSelectedIcon: false,
                      segments: GoalType.values
                          .map((t) => ButtonSegment(value: t, label: Text(t.label)))
                          .toList(),
                      selected: {_type},
                      onSelectionChanged: (s) => setState(() {
                        _type = s.first;
                        if (_type == GoalType.milestone) {
                          _source = GoalProgressSource.manual;
                        }
                      }),
                    ),
                    const SizedBox(height: 16),
                    if (_type == GoalType.numerik) ...[
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _initialCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Nilai Awal',
                              ),
                              keyboardType: const TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              controller: _targetCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Nilai Target *',
                              ),
                              keyboardType: const TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                              validator: (v) {
                                final n = double.tryParse(
                                  (v ?? '').replaceAll(',', '.'),
                                );
                                if (n == null) return 'Masukkan angka valid.';
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _unitCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Satuan',
                          hintText: 'Mis. rupiah, buku, km, jam',
                        ),
                      ),
                    ] else if (_type == GoalType.kebiasaan) ...[
                      TextFormField(
                        controller: _targetCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Target Jumlah Hari *',
                          hintText: 'Mis. 30',
                        ),
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          final n = int.tryParse((v ?? '').trim());
                          if (n == null || n <= 0) {
                            return 'Masukkan jumlah hari > 0.';
                          }
                          return null;
                        },
                      ),
                    ] else ...[
                      Text(
                        'Daftar Milestone *',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _milestoneInputCtrl,
                              decoration: const InputDecoration(
                                hintText: 'Tambah tahapan milestone',
                              ),
                              onSubmitted: (_) => _addMilestone(),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton.filled(
                            tooltip: 'Tambah milestone',
                            icon: const Icon(Icons.add),
                            onPressed: _addMilestone,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      for (final m in _milestones)
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.check_box_outline_blank),
                          title: Text(m.title),
                          trailing: IconButton(
                            tooltip: 'Hapus milestone',
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => setState(
                              () => _milestones.removeWhere((x) => x.id == m.id),
                            ),
                          ),
                        ),
                    ],
                    if (_type != GoalType.milestone) ...[
                      const SizedBox(height: 16),
                      DropdownButtonFormField<GoalProgressSource>(
                        initialValue: _source,
                        decoration: const InputDecoration(
                          labelText: 'Sumber Progres',
                        ),
                        items: GoalProgressSource.values
                            .map(
                              (s) => DropdownMenuItem(
                                value: s,
                                child: Text(s.label),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _source = v);
                        },
                      ),
                      if (_source == GoalProgressSource.transaksi) ...[
                        const SizedBox(height: 8),
                        Card(
                          color: scheme.surfaceContainerHigh,
                          child: const Padding(
                            padding: EdgeInsets.all(12),
                            child: Text(
                              'Sinkronisasi otomatis dari transaksi akan aktif setelah modul Kategori (Naila) & Transaksi terintegrasi. Untuk sementara, progres dapat diperbarui manual atau dari Custom Tracker.',
                            ),
                          ),
                        ),
                      ],
                      if (_source == GoalProgressSource.tracker) ...[
                        const SizedBox(height: 12),
                        if (trackers.isEmpty)
                          const Text(
                            'Belum ada Custom Tracker. Buat tracker terlebih dahulu di tab Tracker.',
                          )
                        else ...[
                          DropdownButtonFormField<String>(
                            initialValue: selectedTracker?.id,
                            decoration: const InputDecoration(
                              labelText: 'Pilih Custom Tracker *',
                            ),
                            items: trackers
                                .map(
                                  (t) => DropdownMenuItem(
                                    value: t.id,
                                    child: Text(t.name),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) => setState(() {
                              _referenceId = v;
                              _referenceFieldId = null;
                            }),
                          ),
                          if (_type == GoalType.numerik &&
                              selectedTracker != null &&
                              selectedTracker.numericFields.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            DropdownButtonFormField<String?>(
                              initialValue: _referenceFieldId,
                              decoration: const InputDecoration(
                                labelText: 'Kolom Numerik (Total/SUM)',
                              ),
                              items: [
                                const DropdownMenuItem<String?>(
                                  value: null,
                                  child: Text('Hitung jumlah record (COUNT)'),
                                ),
                                for (final f in selectedTracker.numericFields)
                                  DropdownMenuItem<String?>(
                                    value: f.id,
                                    child: Text(f.label),
                                  ),
                              ],
                              onChanged: (v) =>
                                  setState(() => _referenceFieldId = v),
                            ),
                          ],
                        ],
                      ],
                    ],
                    const SizedBox(height: 16),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.play_arrow_outlined),
                      title: const Text('Tanggal Mulai'),
                      subtitle: Text(AppDateUtils.formatDate(_startDate)),
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _startDate,
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) {
                          setState(() => _startDate = AppDateUtils.dateOnly(picked));
                        }
                      },
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.flag_outlined),
                      title: const Text('Tenggat (Opsional)'),
                      subtitle: Text(
                        _deadline == null
                            ? 'Belum ditentukan'
                            : AppDateUtils.formatDate(_deadline!),
                      ),
                      trailing: _deadline != null
                          ? IconButton(
                              tooltip: 'Hapus tenggat',
                              icon: const Icon(Icons.clear),
                              onPressed: () => setState(() => _deadline = null),
                            )
                          : const Icon(Icons.chevron_right),
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate:
                              _deadline ?? _startDate.add(const Duration(days: 30)),
                          firstDate: _startDate,
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) {
                          setState(() => _deadline = AppDateUtils.dateOnly(picked));
                        }
                      },
                    ),
                    if (_formError != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        _formError!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.error,
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: _saving ? null : _submit,
                      child: _saving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(isEdit ? 'Simpan Perubahan' : 'Simpan Target'),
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
