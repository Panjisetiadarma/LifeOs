import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/di/providers.dart';
import '../../../core/error/failures.dart';
import '../../../core/utils/app_icons.dart';
import '../../../core/utils/date_formatters.dart';
import '../../../core/utils/id_generator.dart';
import '../application/tracker_controller.dart';
import '../domain/tracker_models.dart';

/// Builder skema Custom Tracker (FR-TRK-01, `/tracker/builder`).
/// Mendukung identitas, 15 tipe kolom, drag-and-drop urutan, duplikasi,
/// konfirmasi hapus kolom berisi data, dan pratinjau formulir langsung.
class TrackerBuilderPage extends ConsumerStatefulWidget {
  const TrackerBuilderPage({super.key, this.trackerId});

  final String? trackerId;

  @override
  ConsumerState<TrackerBuilderPage> createState() => _TrackerBuilderPageState();
}

class _TrackerBuilderPageState extends ConsumerState<TrackerBuilderPage> {
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _unitCtrl = TextEditingController();

  late String _trackerId;
  DateTime _createdAt = DateTime.now();
  String _iconName = 'table_chart';
  TrackerFrequency _frequency = TrackerFrequency.harian;
  TrackerViewMode _defaultView = TrackerViewMode.tabel;
  String? _reminderTime;
  String? _fromTemplate;
  final List<TrackerField> _fields = [];
  bool _loading = false;
  bool _saving = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _trackerId = widget.trackerId ?? IdGenerator.uuidV4();
    if (widget.trackerId != null) {
      _loadExisting(widget.trackerId!);
    }
  }

  Future<void> _loadExisting(String id) async {
    setState(() => _loading = true);
    final existing = await ref.read(trackerRepositoryProvider).getById(id);
    if (!mounted) return;
    if (existing != null) {
      _nameCtrl.text = existing.name;
      _descCtrl.text = existing.description ?? '';
      _unitCtrl.text = existing.unit ?? '';
      _iconName = existing.iconName;
      _frequency = existing.frequency;
      _defaultView = existing.defaultView;
      _reminderTime = existing.reminderTime;
      _fromTemplate = existing.fromTemplate;
      _createdAt = existing.createdAt;
      _fields
        ..clear()
        ..addAll(existing.fields);
    }
    setState(() => _loading = false);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _unitCtrl.dispose();
    super.dispose();
  }

  Future<void> _openFieldEditor({TrackerField? existing, int? index}) async {
    final result = await showModalBottomSheet<TrackerField>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _FieldEditorSheet(
        trackerId: _trackerId,
        sortOrder: index ?? _fields.length,
        existing: existing,
      ),
    );
    if (result == null) return;
    setState(() {
      if (index != null) {
        _fields[index] = result;
      } else {
        _fields.add(result);
      }
      _reindexFields();
    });
  }

  void _duplicateField(int index) {
    final src = _fields[index];
    setState(() {
      _fields.insert(
        index + 1,
        src.copyWith(
          id: IdGenerator.uuidV4(),
          label: '${src.label} (Salinan)',
        ),
      );
      _reindexFields();
    });
  }

  Future<void> _removeField(int index) async {
    final field = _fields[index];
    final hasValues = widget.trackerId != null
        ? await ref.read(trackerRepositoryProvider).fieldHasValues(field.id)
        : false;
    if (hasValues && mounted) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Hapus Kolom Berisi Data?'),
          content: Text(
            'Kolom "${field.label}" sudah memiliki data pada catatan yang tersimpan. Menghapus kolom ini akan ikut menghapus seluruh nilainya.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Hapus Kolom'),
            ),
          ],
        ),
      );
      if (ok != true) return;
    }
    setState(() {
      _fields.removeAt(index);
      _reindexFields();
    });
  }

  void _reindexFields() {
    for (var i = 0; i < _fields.length; i++) {
      _fields[i] = _fields[i].copyWith(sortOrder: i);
    }
  }

  Future<void> _pickReminderTime() async {
    final parsed = AppDateUtils.parseHourMinute(_reminderTime);
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: parsed?.hour ?? 21,
        minute: parsed?.minute ?? 0,
      ),
    );
    if (picked != null) {
      setState(() {
        _reminderTime =
            '${AppDateUtils.twoDigits(picked.hour)}:${AppDateUtils.twoDigits(picked.minute)}';
      });
    }
  }

  Future<void> _save() async {
    setState(() => _errorText = null);
    _reindexFields();
    final now = DateTime.now();
    final userId = ref.read(activeUserIdProvider);

    final tracker = Tracker(
      id: _trackerId,
      userId: userId,
      name: _nameCtrl.text.trim(),
      description:
          _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
      iconName: _iconName,
      unit: _unitCtrl.text.trim().isEmpty ? null : _unitCtrl.text.trim(),
      frequency: _frequency,
      defaultView: _defaultView,
      fromTemplate: _fromTemplate,
      reminderTime: _reminderTime,
      createdAt: _createdAt,
      updatedAt: now,
      fields: List<TrackerField>.from(_fields),
    );

    final errors = TrackerValidator.validateSchema(tracker);
    if (errors.isNotEmpty) {
      setState(() => _errorText = errors.values.first);
      return;
    }

    setState(() => _saving = true);
    try {
      await ref
          .read(trackerListControllerProvider.notifier)
          .saveSchema(tracker);
      if (!mounted) return;
      if (widget.trackerId == null) {
        context.pushReplacement(AppRoutes.trackerDetailPath(tracker.id));
      } else {
        context.pop(true);
      }
    } on ValidationFailure catch (f) {
      setState(() => _errorText = f.message);
    } catch (_) {
      setState(() => _errorText = 'Gagal menyimpan skema tracker.');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.trackerId != null;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Ubah Skema Tracker' : 'Buat Tracker Baru'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilledButton(
              onPressed: _saving || _loading ? null : _save,
              child: const Text('Simpan'),
            ),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 48),
              children: [
                if (_errorText != null) ...[
                  Card(
                    color: scheme.errorContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        _errorText!,
                        style: textTheme.bodyMedium?.copyWith(
                          color: scheme.onErrorContainer,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                Text('1. Identitas Tracker', style: textTheme.titleMedium),
                const SizedBox(height: 10),
                TextField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nama Tracker *',
                    hintText: 'Mis. Olahraga Harian / Buku Bacaan',
                  ),
                  maxLength: 80,
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _descCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Deskripsi (Opsional)',
                  ),
                  maxLines: 2,
                  maxLength: 255,
                ),
                const SizedBox(height: 10),
                Text('Pilih Ikon', style: textTheme.labelLarge),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final entry in AppIcons.trackerIcons.entries)
                      ChoiceChip(
                        showCheckmark: false,
                        label: Icon(entry.value, size: 20),
                        selected: _iconName == entry.key,
                        onSelected: (_) =>
                            setState(() => _iconName = entry.key),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<TrackerFrequency>(
                        initialValue: _frequency,
                        decoration: const InputDecoration(
                          labelText: 'Frekuensi',
                        ),
                        items: TrackerFrequency.values
                            .map(
                              (f) => DropdownMenuItem(
                                value: f,
                                child: Text(f.label),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _frequency = v);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<TrackerViewMode>(
                        initialValue: _defaultView,
                        decoration: const InputDecoration(
                          labelText: 'Tampilan Awal',
                        ),
                        items: TrackerViewMode.values
                            .map(
                              (m) => DropdownMenuItem(
                                value: m,
                                child: Text(m.label),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _defaultView = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _unitCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Satuan Utama (Opsional)',
                    hintText: 'Mis. km, gelas, hal',
                  ),
                  maxLength: 24,
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.notifications_outlined),
                  title: const Text('Pengingat Pengisian Harian'),
                  subtitle: Text(
                    _reminderTime == null
                        ? 'Tidak aktif'
                        : 'Setiap hari pukul $_reminderTime',
                  ),
                  trailing: _reminderTime != null
                      ? IconButton(
                          tooltip: 'Nonaktifkan pengingat',
                          icon: const Icon(Icons.clear),
                          onPressed: () => setState(() => _reminderTime = null),
                        )
                      : const Icon(Icons.chevron_right),
                  onTap: _pickReminderTime,
                ),
                const Divider(height: 28),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '2. Kolom Dinamis (${_fields.length})',
                        style: textTheme.titleMedium,
                      ),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: () => _openFieldEditor(),
                      icon: const Icon(Icons.add),
                      label: const Text('Tambah Kolom'),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Tahan dan geser ikon garis untuk mengatur urutan kolom.',
                  style: textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                if (_fields.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Center(
                        child: Text(
                          'Belum ada kolom. Tambahkan minimal 1 kolom.',
                          style: textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  )
                else
                  ReorderableListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _fields.length,
                    onReorderItem: (oldIndex, newIndex) {
                      setState(() {
                        final item = _fields.removeAt(oldIndex);
                        _fields.insert(newIndex, item);
                        _reindexFields();
                      });
                    },
                    itemBuilder: (context, index) {
                      final field = _fields[index];
                      return Card(
                        key: ValueKey(field.id),
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: ReorderableDragStartListener(
                            index: index,
                            child: const Icon(Icons.drag_handle),
                          ),
                          title: Text(
                            '${field.label}${field.isRequired ? ' *' : ''}',
                          ),
                          subtitle: Text(
                            '${field.type.label}${field.unit != null ? ' (${field.unit})' : ''}',
                          ),
                          trailing: PopupMenuButton<String>(
                            onSelected: (action) {
                              if (action == 'edit') {
                                _openFieldEditor(existing: field, index: index);
                              } else if (action == 'dup') {
                                _duplicateField(index);
                              } else if (action == 'del') {
                                _removeField(index);
                              }
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(value: 'edit', child: Text('Ubah')),
                              PopupMenuItem(
                                value: 'dup',
                                child: Text('Gandakan'),
                              ),
                              PopupMenuItem(value: 'del', child: Text('Hapus')),
                            ],
                          ),
                          onTap: () =>
                              _openFieldEditor(existing: field, index: index),
                        ),
                      );
                    },
                  ),
                if (_fields.isNotEmpty) ...[
                  const Divider(height: 28),
                  Text('3. Pratinjau Formulir', style: textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Card(
                    color: scheme.surfaceContainerLow,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (final f in _fields) ...[
                            _FieldPreviewItem(field: f),
                            const SizedBox(height: 10),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}

class _FieldPreviewItem extends StatelessWidget {
  const _FieldPreviewItem({required this.field});

  final TrackerField field;

  @override
  Widget build(BuildContext context) {
    final label = '${field.label}${field.isRequired ? ' *' : ''}';
    if (field.type == TrackerFieldType.kotakCentang) {
      return CheckboxListTile(
        value: field.defaultValue == 'true',
        onChanged: null,
        contentPadding: EdgeInsets.zero,
        title: Text(label),
        subtitle: field.helpText != null ? Text(field.helpText!) : null,
      );
    }
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        helperText: field.helpText,
        suffixText: field.unit,
        enabled: false,
      ),
      child: Text(
        field.defaultValue ?? '(${field.type.label})',
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _FieldEditorSheet extends StatefulWidget {
  const _FieldEditorSheet({
    required this.trackerId,
    required this.sortOrder,
    this.existing,
  });

  final String trackerId;
  final int sortOrder;
  final TrackerField? existing;

  @override
  State<_FieldEditorSheet> createState() => _FieldEditorSheetState();
}

class _FieldEditorSheetState extends State<_FieldEditorSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _labelCtrl;
  late final TextEditingController _defaultCtrl;
  late final TextEditingController _optionsCtrl;
  late final TextEditingController _minCtrl;
  late final TextEditingController _maxCtrl;
  late final TextEditingController _unitCtrl;
  late final TextEditingController _helpCtrl;
  late final TextEditingController _errCtrl;

  late TrackerFieldType _type;
  late bool _isRequired;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _labelCtrl = TextEditingController(text: e?.label ?? '');
    _defaultCtrl = TextEditingController(text: e?.defaultValue ?? '');
    _optionsCtrl = TextEditingController(text: e?.options.join(', ') ?? '');
    _minCtrl = TextEditingController(text: e?.minValue?.toString() ?? '');
    _maxCtrl = TextEditingController(text: e?.maxValue?.toString() ?? '');
    _unitCtrl = TextEditingController(text: e?.unit ?? '');
    _helpCtrl = TextEditingController(text: e?.helpText ?? '');
    _errCtrl = TextEditingController(text: e?.errorMessage ?? '');
    _type = e?.type ?? TrackerFieldType.teksPendek;
    _isRequired = e?.isRequired ?? false;
  }

  @override
  void dispose() {
    _labelCtrl.dispose();
    _defaultCtrl.dispose();
    _optionsCtrl.dispose();
    _minCtrl.dispose();
    _maxCtrl.dispose();
    _unitCtrl.dispose();
    _helpCtrl.dispose();
    _errCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final options = _type.hasOptions
        ? _optionsCtrl.text
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toSet()
            .toList()
        : const <String>[];
    final minVal = _type.isNumeric
        ? double.tryParse(_minCtrl.text.replaceAll(',', '.').trim())
        : null;
    final maxVal = _type.isNumeric
        ? double.tryParse(_maxCtrl.text.replaceAll(',', '.').trim())
        : null;

    Navigator.of(context).pop(
      TrackerField(
        id: widget.existing?.id ?? IdGenerator.uuidV4(),
        trackerId: widget.trackerId,
        label: _labelCtrl.text.trim(),
        type: _type,
        isRequired: _isRequired,
        defaultValue:
            _defaultCtrl.text.trim().isEmpty ? null : _defaultCtrl.text.trim(),
        options: options,
        minValue: minVal,
        maxValue: maxVal,
        unit: _unitCtrl.text.trim().isEmpty ? null : _unitCtrl.text.trim(),
        helpText: _helpCtrl.text.trim().isEmpty ? null : _helpCtrl.text.trim(),
        errorMessage:
            _errCtrl.text.trim().isEmpty ? null : _errCtrl.text.trim(),
        sortOrder: widget.sortOrder,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: DraggableScrollableSheet(
        initialChildSize: 0.85,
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
                      widget.existing == null ? 'Tambah Kolom' : 'Ubah Kolom',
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
                      controller: _labelCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Nama Kolom *',
                        hintText: 'Mis. Jarak Tempuh',
                      ),
                      maxLength: 60,
                      validator: (v) => v == null || v.trim().isEmpty
                          ? 'Nama kolom wajib diisi.'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<TrackerFieldType>(
                      initialValue: _type,
                      decoration: const InputDecoration(labelText: 'Tipe Data'),
                      items: TrackerFieldType.values
                          .map(
                            (t) => DropdownMenuItem(
                              value: t,
                              child: Text(t.label),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _type = v);
                      },
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Wajib Diisi'),
                      value: _isRequired,
                      onChanged: (v) => setState(() => _isRequired = v),
                    ),
                    if (_type.hasOptions) ...[
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: _optionsCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Daftar Opsi (pisahkan koma) *',
                          hintText: 'Mis. Lari, Sepeda, Renang',
                        ),
                        validator: (v) {
                          final opts = (v ?? '')
                              .split(',')
                              .map((e) => e.trim())
                              .where((e) => e.isNotEmpty)
                              .toList();
                          if (opts.isEmpty) {
                            return 'Masukkan minimal satu opsi pilihan.';
                          }
                          return null;
                        },
                      ),
                    ],
                    if (_type.isNumeric) ...[
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _minCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Minimum',
                              ),
                              keyboardType: const TextInputType.numberWithOptions(
                                decimal: true,
                                signed: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              controller: _maxCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Maksimum',
                              ),
                              keyboardType: const TextInputType.numberWithOptions(
                                decimal: true,
                                signed: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: _unitCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Satuan (Opsional)',
                          hintText: 'Mis. km, kg, gelas',
                        ),
                        maxLength: 24,
                      ),
                    ],
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _defaultCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Nilai Bawaan (Opsional)',
                      ),
                      maxLength: 160,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _helpCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Teks Bantuan (Opsional)',
                      ),
                      maxLength: 160,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _errCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Pesan Kesalahan Kustom (Opsional)',
                      ),
                      maxLength: 160,
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: _submit,
                      child: const Text('Simpan Kolom'),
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
