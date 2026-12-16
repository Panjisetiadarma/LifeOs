import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/error/failures.dart';
import '../../../core/utils/attachment_storage.dart';
import '../../../core/utils/date_formatters.dart';
import '../../../core/utils/id_generator.dart';
import '../application/tracker_controller.dart';
import '../domain/tracker_models.dart';

/// Formulir pengisian catatan Custom Tracker yang dibangun otomatis dari skema
/// (FR-TRK-02). Mendukung seluruh 15 tipe kolom, tombol Salin Record Terakhir,
/// dan reset ke nilai bawaan.
class TrackerRecordFormPage extends ConsumerStatefulWidget {
  const TrackerRecordFormPage({
    super.key,
    required this.trackerId,
    this.existing,
  });

  final String trackerId;
  final TrackerRecord? existing;

  @override
  ConsumerState<TrackerRecordFormPage> createState() =>
      _TrackerRecordFormPageState();
}

class _TrackerRecordFormPageState extends ConsumerState<TrackerRecordFormPage> {
  final _notesCtrl = TextEditingController();
  final Map<String, TextEditingController> _textCtrls = {};
  final Map<String, TextEditingController> _hourCtrls = {};
  final Map<String, TextEditingController> _minCtrls = {};
  final Map<String, DateTime?> _dateValues = {};
  final Map<String, bool> _boolValues = {};
  final Map<String, String?> _singleValues = {};
  final Map<String, Set<String>> _multiValues = {};
  final Map<String, double?> _scaleValues = {};
  final Map<String, String?> _fileValues = {};
  Map<String, String> _fieldErrors = {};

  late DateTime _recordedAt;
  bool _initialized = false;
  bool _saving = false;
  String? _bannerError;

  @override
  void initState() {
    super.initState();
    _recordedAt = widget.existing?.recordedAt ?? DateTime.now();
    _notesCtrl.text = widget.existing?.notes ?? '';
  }

  @override
  void dispose() {
    _notesCtrl.dispose();
    for (final c in _textCtrls.values) {
      c.dispose();
    }
    for (final c in _hourCtrls.values) {
      c.dispose();
    }
    for (final c in _minCtrls.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _initFields(Tracker tracker, {TrackerRecord? source, bool useDefaults = true}) {
    for (final f in tracker.fields) {
      final existingVal = source?.values[f.id];
      switch (f.type) {
        case TrackerFieldType.teksPendek:
        case TrackerFieldType.teksPanjang:
        case TrackerFieldType.tautan:
          final text = existingVal?.textValue ?? (useDefaults ? (f.defaultValue ?? '') : '');
          (_textCtrls[f.id] ??= TextEditingController()).text = text;
        case TrackerFieldType.bilanganBulat:
        case TrackerFieldType.desimal:
        case TrackerFieldType.mataUang:
        case TrackerFieldType.persentase:
          final text = existingVal?.numberValue != null
              ? (f.type == TrackerFieldType.bilanganBulat
                  ? existingVal!.numberValue!.round().toString()
                  : existingVal!.numberValue!.toString())
              : (useDefaults ? (f.defaultValue ?? '') : '');
          (_textCtrls[f.id] ??= TextEditingController()).text = text;
        case TrackerFieldType.durasi:
          final totalMin = existingVal?.numberValue?.round() ??
              (useDefaults ? int.tryParse(f.defaultValue ?? '') : null);
          (_hourCtrls[f.id] ??= TextEditingController()).text =
              totalMin != null ? (totalMin ~/ 60).toString() : '';
          (_minCtrls[f.id] ??= TextEditingController()).text =
              totalMin != null ? (totalMin % 60).toString() : '';
        case TrackerFieldType.tanggal:
        case TrackerFieldType.waktu:
          _dateValues[f.id] = existingVal?.dateValue ??
              (useDefaults && f.defaultValue != null
                  ? DateTime.tryParse(f.defaultValue!)
                  : null);
        case TrackerFieldType.kotakCentang:
          _boolValues[f.id] = existingVal?.boolValue ??
              (useDefaults && f.defaultValue?.toLowerCase() == 'true');
        case TrackerFieldType.pilihanTunggal:
          final candidate = existingVal?.textValue ??
              (useDefaults ? f.defaultValue : null);
          _singleValues[f.id] =
              candidate != null && f.options.contains(candidate)
                  ? candidate
                  : null;
        case TrackerFieldType.pilihanGanda:
          _multiValues[f.id] = {
            ...?existingVal?.multiValues?.where(f.options.contains),
          };
        case TrackerFieldType.skala:
          _scaleValues[f.id] = existingVal?.numberValue ??
              (useDefaults ? double.tryParse(f.defaultValue ?? '') : null);
        case TrackerFieldType.foto:
          _fileValues[f.id] = existingVal?.fileValue;
      }
    }
    _initialized = true;
  }

  Future<void> _copyLastRecord(Tracker tracker) async {
    final latest = await ref
        .read(trackerDetailControllerProvider(widget.trackerId).notifier)
        .getLatestRecord();
    if (!mounted) return;
    if (latest == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Belum ada catatan sebelumnya untuk disalin.')),
      );
      return;
    }
    setState(() {
      _initFields(tracker, source: latest, useDefaults: false);
      _notesCtrl.text = latest.notes ?? '';
      _fieldErrors = {};
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Nilai dari catatan terakhir berhasil disalin.')),
    );
  }

  Future<void> _pickPhoto(String fieldId, ImageSource source) async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: source,
        maxWidth: 1280,
        imageQuality: 75,
      );
      if (picked == null) return;
      final savedPath = await AttachmentStorage.persistImage(picked.path);
      if (mounted) {
        setState(() {
          _fileValues[fieldId] = savedPath;
          _fieldErrors.remove(fieldId);
        });
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal mengambil foto.')),
        );
      }
    }
  }

  Map<String, TrackerValue> _collectValues(
    Tracker tracker,
    String recordId,
    Map<String, String> parseErrors,
  ) {
    final result = <String, TrackerValue>{};
    for (final f in tracker.fields) {
      final valId = widget.existing?.values[f.id]?.id ?? IdGenerator.uuidV4();
      switch (f.type) {
        case TrackerFieldType.teksPendek:
        case TrackerFieldType.teksPanjang:
        case TrackerFieldType.tautan:
          final text = _textCtrls[f.id]?.text.trim() ?? '';
          if (text.isNotEmpty) {
            result[f.id] = TrackerValue(
              id: valId,
              recordId: recordId,
              fieldId: f.id,
              textValue: text,
            );
          }
        case TrackerFieldType.bilanganBulat:
        case TrackerFieldType.desimal:
        case TrackerFieldType.mataUang:
        case TrackerFieldType.persentase:
          final raw = _textCtrls[f.id]?.text.trim().replaceAll(',', '.') ?? '';
          if (raw.isNotEmpty) {
            final parsed = double.tryParse(raw);
            if (parsed == null) {
              parseErrors[f.id] = '${f.label} harus berupa angka valid.';
            } else {
              result[f.id] = TrackerValue(
                id: valId,
                recordId: recordId,
                fieldId: f.id,
                numberValue: parsed,
              );
            }
          }
        case TrackerFieldType.durasi:
          final hRaw = _hourCtrls[f.id]?.text.trim() ?? '';
          final mRaw = _minCtrls[f.id]?.text.trim() ?? '';
          if (hRaw.isNotEmpty || mRaw.isNotEmpty) {
            final h = hRaw.isEmpty ? 0 : int.tryParse(hRaw);
            final m = mRaw.isEmpty ? 0 : int.tryParse(mRaw);
            if (h == null || m == null || h < 0 || m < 0) {
              parseErrors[f.id] = 'Masukkan jam dan menit yang valid.';
            } else {
              result[f.id] = TrackerValue(
                id: valId,
                recordId: recordId,
                fieldId: f.id,
                numberValue: (h * 60 + m).toDouble(),
              );
            }
          }
        case TrackerFieldType.tanggal:
        case TrackerFieldType.waktu:
          final dt = _dateValues[f.id];
          if (dt != null) {
            result[f.id] = TrackerValue(
              id: valId,
              recordId: recordId,
              fieldId: f.id,
              dateValue: dt,
            );
          }
        case TrackerFieldType.kotakCentang:
          final checked = _boolValues[f.id] ?? false;
          result[f.id] = TrackerValue(
            id: valId,
            recordId: recordId,
            fieldId: f.id,
            boolValue: checked,
          );
        case TrackerFieldType.pilihanTunggal:
          final sel = _singleValues[f.id];
          if (sel != null && sel.isNotEmpty) {
            result[f.id] = TrackerValue(
              id: valId,
              recordId: recordId,
              fieldId: f.id,
              textValue: sel,
            );
          }
        case TrackerFieldType.pilihanGanda:
          final sel = _multiValues[f.id] ?? const {};
          if (sel.isNotEmpty) {
            result[f.id] = TrackerValue(
              id: valId,
              recordId: recordId,
              fieldId: f.id,
              multiValues: sel.toList(),
            );
          }
        case TrackerFieldType.skala:
          final score = _scaleValues[f.id];
          if (score != null) {
            result[f.id] = TrackerValue(
              id: valId,
              recordId: recordId,
              fieldId: f.id,
              numberValue: score,
            );
          }
        case TrackerFieldType.foto:
          final path = _fileValues[f.id];
          if (path != null && path.isNotEmpty) {
            result[f.id] = TrackerValue(
              id: valId,
              recordId: recordId,
              fieldId: f.id,
              fileValue: path,
            );
          }
      }
    }
    return result;
  }

  Future<void> _submit(Tracker tracker) async {
    final recordId = widget.existing?.id ?? IdGenerator.uuidV4();
    final parseErrors = <String, String>{};
    final values = _collectValues(tracker, recordId, parseErrors);
    final domainErrors = TrackerValidator.validateRecord(
      fields: tracker.fields,
      values: values,
    );
    final allErrors = {...domainErrors, ...parseErrors};
    if (allErrors.isNotEmpty) {
      setState(() {
        _fieldErrors = allErrors;
        _bannerError = 'Periksa kembali kolom yang ditandai.';
      });
      return;
    }

    final now = DateTime.now();
    final record = TrackerRecord(
      id: recordId,
      trackerId: tracker.id,
      recordedAt: _recordedAt,
      summaryTitle: TrackerValidator.buildSummaryTitle(
        tracker.fields,
        values,
        _recordedAt,
      ),
      notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
      isFavorite: widget.existing?.isFavorite ?? false,
      createdAt: widget.existing?.createdAt ?? now,
      updatedAt: now,
      values: values,
    );

    setState(() {
      _saving = true;
      _fieldErrors = {};
      _bannerError = null;
    });
    try {
      await ref
          .read(trackerDetailControllerProvider(widget.trackerId).notifier)
          .saveRecord(record);
      if (mounted) Navigator.of(context).pop(true);
    } on ValidationFailure catch (f) {
      setState(() {
        _fieldErrors = f.fieldErrors;
        _bannerError = f.message;
      });
    } catch (_) {
      setState(() => _bannerError = 'Gagal menyimpan catatan tracker.');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final detailAsync = ref.watch(
      trackerDetailControllerProvider(widget.trackerId),
    );
    final scheme = Theme.of(context).colorScheme;
    final isEdit = widget.existing != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEdit
              ? 'Ubah Catatan'
              : 'Tambah ${detailAsync.value?.tracker.name ?? 'Catatan'}',
        ),
        actions: [
          if (detailAsync.value != null && !isEdit) ...[
            IconButton(
              tooltip: 'Salin record terakhir',
              icon: const Icon(Icons.content_copy_outlined),
              onPressed: () => _copyLastRecord(detailAsync.value!.tracker),
            ),
            IconButton(
              tooltip: 'Reset ke nilai bawaan',
              icon: const Icon(Icons.refresh),
              onPressed: () => setState(() {
                _initFields(detailAsync.value!.tracker, useDefaults: true);
                _notesCtrl.clear();
                _fieldErrors = {};
              }),
            ),
          ],
        ],
      ),
      body: detailAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => const Center(child: Text('Gagal memuat skema tracker.')),
        data: (state) {
          final tracker = state.tracker;
          if (!_initialized) {
            _initFields(tracker, source: widget.existing);
          }

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
            children: [
              if (_bannerError != null) ...[
                Card(
                  color: scheme.errorContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      _bannerError!,
                      style: TextStyle(color: scheme.onErrorContainer),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.calendar_today_outlined),
                title: const Text('Waktu Pencatatan'),
                subtitle: Text(AppDateUtils.formatDateTime(_recordedAt)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: _recordedAt,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2100),
                  );
                  if (date == null || !context.mounted) return;
                  final time = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.fromDateTime(_recordedAt),
                  );
                  if (mounted) {
                    setState(() {
                      _recordedAt = DateTime(
                        date.year,
                        date.month,
                        date.day,
                        time?.hour ?? _recordedAt.hour,
                        time?.minute ?? _recordedAt.minute,
                      );
                    });
                  }
                },
              ),
              const Divider(height: 16),
              for (final field in tracker.fields) ...[
                _buildFieldInput(context, field),
                const SizedBox(height: 14),
              ],
              TextField(
                controller: _notesCtrl,
                decoration: const InputDecoration(
                  labelText: 'Catatan Tambahan (Opsional)',
                ),
                maxLines: 3,
                maxLength: 500,
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _saving ? null : () => _submit(tracker),
                child: _saving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(isEdit ? 'Simpan Perubahan' : 'Simpan Catatan'),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFieldInput(BuildContext context, TrackerField field) {
    final label = '${field.label}${field.isRequired ? ' *' : ''}';
    final error = _fieldErrors[field.id];
    final scheme = Theme.of(context).colorScheme;

    switch (field.type) {
      case TrackerFieldType.teksPendek:
        return TextField(
          controller: _textCtrls[field.id],
          decoration: InputDecoration(
            labelText: label,
            helperText: field.helpText,
            errorText: error,
          ),
        );
      case TrackerFieldType.teksPanjang:
        return TextField(
          controller: _textCtrls[field.id],
          maxLines: 4,
          decoration: InputDecoration(
            labelText: label,
            helperText: field.helpText,
            errorText: error,
          ),
        );
      case TrackerFieldType.tautan:
        return TextField(
          controller: _textCtrls[field.id],
          keyboardType: TextInputType.url,
          decoration: InputDecoration(
            labelText: label,
            hintText: 'https://...',
            helperText: field.helpText,
            errorText: error,
          ),
        );
      case TrackerFieldType.bilanganBulat:
        return TextField(
          controller: _textCtrls[field.id],
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: label,
            suffixText: field.unit,
            helperText: field.helpText,
            errorText: error,
          ),
        );
      case TrackerFieldType.desimal:
      case TrackerFieldType.mataUang:
      case TrackerFieldType.persentase:
        return TextField(
          controller: _textCtrls[field.id],
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: label,
            prefixText: field.type == TrackerFieldType.mataUang ? 'Rp ' : null,
            suffixText: field.type == TrackerFieldType.persentase
                ? '%'
                : field.unit,
            helperText: field.helpText,
            errorText: error,
          ),
        );
      case TrackerFieldType.durasi:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _hourCtrls[field.id],
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Jam',
                      suffixText: 'jam',
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _minCtrls[field.id],
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Menit',
                      suffixText: 'mnt',
                    ),
                  ),
                ),
              ],
            ),
            if (error != null) ...[
              const SizedBox(height: 6),
              Text(error, style: TextStyle(color: scheme.error, fontSize: 12)),
            ],
          ],
        );
      case TrackerFieldType.tanggal:
        final dt = _dateValues[field.id];
        return InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            helperText: field.helpText,
            errorText: error,
          ),
          child: InkWell(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: dt ?? DateTime.now(),
                firstDate: DateTime(1900),
                lastDate: DateTime(2100),
              );
              if (picked != null) {
                setState(() => _dateValues[field.id] = picked);
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(dt == null ? 'Pilih tanggal' : AppDateUtils.formatDate(dt)),
                  const Icon(Icons.calendar_month_outlined),
                ],
              ),
            ),
          ),
        );
      case TrackerFieldType.waktu:
        final dt = _dateValues[field.id];
        return InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            helperText: field.helpText,
            errorText: error,
          ),
          child: InkWell(
            onTap: () async {
              final picked = await showTimePicker(
                context: context,
                initialTime:
                    dt != null ? TimeOfDay.fromDateTime(dt) : TimeOfDay.now(),
              );
              if (picked != null) {
                final now = DateTime.now();
                setState(() {
                  _dateValues[field.id] = DateTime(
                    now.year,
                    now.month,
                    now.day,
                    picked.hour,
                    picked.minute,
                  );
                });
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(dt == null ? 'Pilih waktu' : AppDateUtils.formatTime(dt)),
                  const Icon(Icons.access_time),
                ],
              ),
            ),
          ),
        );
      case TrackerFieldType.pilihanTunggal:
        return DropdownButtonFormField<String?>(
          initialValue: _singleValues[field.id],
          decoration: InputDecoration(
            labelText: label,
            helperText: field.helpText,
            errorText: error,
          ),
          items: [
            if (!field.isRequired)
              const DropdownMenuItem<String?>(
                value: null,
                child: Text('— Tidak dipilih —'),
              ),
            for (final opt in field.options)
              DropdownMenuItem<String?>(value: opt, child: Text(opt)),
          ],
          onChanged: (v) => setState(() => _singleValues[field.id] = v),
        );
      case TrackerFieldType.pilihanGanda:
        final selected = _multiValues[field.id] ?? {};
        return InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            helperText: field.helpText,
            errorText: error,
          ),
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final opt in field.options)
                FilterChip(
                  label: Text(opt),
                  selected: selected.contains(opt),
                  onSelected: (on) {
                    setState(() {
                      final next = {...selected};
                      if (on) {
                        next.add(opt);
                      } else {
                        next.remove(opt);
                      }
                      _multiValues[field.id] = next;
                    });
                  },
                ),
            ],
          ),
        );
      case TrackerFieldType.kotakCentang:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(label),
              subtitle: field.helpText != null ? Text(field.helpText!) : null,
              value: _boolValues[field.id] ?? false,
              onChanged: (v) => setState(() => _boolValues[field.id] = v),
            ),
            if (error != null)
              Text(error, style: TextStyle(color: scheme.error, fontSize: 12)),
          ],
        );
      case TrackerFieldType.skala:
        final min = (field.minValue ?? 1).round();
        final max = (field.maxValue ?? 5).round().clamp(min + 1, 10);
        final current = _scaleValues[field.id];
        return InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            helperText: field.helpText,
            errorText: error,
          ),
          child: Wrap(
            spacing: 4,
            children: [
              for (var v = min; v <= max; v++)
                ChoiceChip(
                  label: Text('$v'),
                  selected: current?.round() == v,
                  onSelected: (on) => setState(
                    () => _scaleValues[field.id] = on ? v.toDouble() : null,
                  ),
                ),
            ],
          ),
        );
      case TrackerFieldType.foto:
        final path = _fileValues[field.id];
        return InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            helperText: field.helpText,
            errorText: error,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (path != null && File(path).existsSync()) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(
                    File(path),
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
              ],
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    icon: const Icon(Icons.photo_camera_outlined),
                    label: const Text('Kamera'),
                    onPressed: () => _pickPhoto(field.id, ImageSource.camera),
                  ),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.photo_library_outlined),
                    label: const Text('Galeri'),
                    onPressed: () => _pickPhoto(field.id, ImageSource.gallery),
                  ),
                  if (path != null)
                    TextButton.icon(
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Hapus'),
                      onPressed: () =>
                          setState(() => _fileValues[field.id] = null),
                    ),
                ],
              ),
            ],
          ),
        );
    }
  }
}
