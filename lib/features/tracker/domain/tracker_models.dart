import '../../../core/utils/id_generator.dart';

/// Slot penyimpanan fisik pada tabel EAV `tracker_values` (PRD Bagian 6).
enum EavStorageSlot { text, number, date, file, boolean, json }

/// 15 tipe kolom Custom Tracker (superset 14 tipe SRS + `tautan` SDD, PRD Bab 6).
enum TrackerFieldType {
  teksPendek('teks_pendek', 'Teks Pendek', EavStorageSlot.text),
  teksPanjang('teks_panjang', 'Teks Panjang', EavStorageSlot.text),
  bilanganBulat('bilangan_bulat', 'Bilangan Bulat', EavStorageSlot.number),
  desimal('desimal', 'Bilangan Desimal', EavStorageSlot.number),
  mataUang('mata_uang', 'Mata Uang', EavStorageSlot.number),
  tanggal('tanggal', 'Tanggal', EavStorageSlot.date),
  waktu('waktu', 'Waktu', EavStorageSlot.date),
  durasi('durasi', 'Durasi (menit)', EavStorageSlot.number),
  pilihanTunggal('pilihan_tunggal', 'Pilihan Tunggal', EavStorageSlot.text),
  pilihanGanda('pilihan_ganda', 'Pilihan Ganda', EavStorageSlot.json),
  kotakCentang('kotak_centang', 'Kotak Centang', EavStorageSlot.boolean),
  skala('skala', 'Skala Penilaian', EavStorageSlot.number),
  persentase('persentase', 'Persentase', EavStorageSlot.number),
  foto('foto', 'Foto', EavStorageSlot.file),
  tautan('tautan', 'Tautan (URL)', EavStorageSlot.text);

  const TrackerFieldType(this.code, this.label, this.slot);
  final String code;
  final String label;
  final EavStorageSlot slot;

  bool get isNumeric => slot == EavStorageSlot.number;
  bool get hasOptions =>
      this == TrackerFieldType.pilihanTunggal ||
      this == TrackerFieldType.pilihanGanda;

  static TrackerFieldType fromCode(String raw) {
    return switch (raw) {
      'teks' => TrackerFieldType.teksPendek,
      'angka' => TrackerFieldType.desimal,
      'dropdown' => TrackerFieldType.pilihanTunggal,
      'multi-pilihan' || 'multi_pilihan' => TrackerFieldType.pilihanGanda,
      'centang' => TrackerFieldType.kotakCentang,
      'rating' => TrackerFieldType.skala,
      'persen' => TrackerFieldType.persentase,
      _ => TrackerFieldType.values.firstWhere(
        (e) => e.code == raw,
        orElse: () => TrackerFieldType.teksPendek,
      ),
    };
  }
}

enum TrackerFrequency {
  harian('harian', 'Harian'),
  bebas('bebas', 'Bebas');

  const TrackerFrequency(this.code, this.label);
  final String code;
  final String label;

  static TrackerFrequency fromCode(String raw) => TrackerFrequency.values
      .firstWhere((e) => e.code == raw, orElse: () => TrackerFrequency.bebas);
}

enum TrackerViewMode {
  tabel('tabel', 'Tabel'),
  kartu('kartu', 'Kartu'),
  kalender('kalender', 'Kalender'),
  grafik('grafik', 'Grafik');

  const TrackerViewMode(this.code, this.label);
  final String code;
  final String label;

  static TrackerViewMode fromCode(String raw) {
    if (raw == 'daftar') return TrackerViewMode.tabel;
    return TrackerViewMode.values.firstWhere(
      (e) => e.code == raw,
      orElse: () => TrackerViewMode.tabel,
    );
  }
}

enum AggregationOp { count, sum, avg, min, max }

/// Definisi kolom dinamis (SDD 3.4.9).
class TrackerField {
  const TrackerField({
    required this.id,
    required this.trackerId,
    required this.label,
    required this.type,
    required this.sortOrder,
    this.isRequired = false,
    this.defaultValue,
    this.options = const [],
    this.minValue,
    this.maxValue,
    this.unit,
    this.helpText,
    this.errorMessage,
  });

  final String id;
  final String trackerId;
  final String label;
  final TrackerFieldType type;
  final bool isRequired;
  final String? defaultValue;
  final List<String> options;
  final double? minValue;
  final double? maxValue;
  final String? unit;
  final String? helpText;
  final String? errorMessage;
  final int sortOrder;

  TrackerField copyWith({
    String? id,
    String? trackerId,
    String? label,
    TrackerFieldType? type,
    bool? isRequired,
    String? defaultValue,
    bool clearDefaultValue = false,
    List<String>? options,
    double? minValue,
    bool clearMinValue = false,
    double? maxValue,
    bool clearMaxValue = false,
    String? unit,
    bool clearUnit = false,
    String? helpText,
    bool clearHelpText = false,
    String? errorMessage,
    bool clearErrorMessage = false,
    int? sortOrder,
  }) {
    return TrackerField(
      id: id ?? this.id,
      trackerId: trackerId ?? this.trackerId,
      label: label ?? this.label,
      type: type ?? this.type,
      isRequired: isRequired ?? this.isRequired,
      defaultValue:
          clearDefaultValue ? null : (defaultValue ?? this.defaultValue),
      options: options ?? this.options,
      minValue: clearMinValue ? null : (minValue ?? this.minValue),
      maxValue: clearMaxValue ? null : (maxValue ?? this.maxValue),
      unit: clearUnit ? null : (unit ?? this.unit),
      helpText: clearHelpText ? null : (helpText ?? this.helpText),
      errorMessage:
          clearErrorMessage ? null : (errorMessage ?? this.errorMessage),
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}

/// Metadata Custom Tracker (SDD 3.4.8).
class Tracker {
  const Tracker({
    required this.id,
    required this.userId,
    required this.name,
    required this.iconName,
    required this.frequency,
    required this.defaultView,
    required this.createdAt,
    required this.updatedAt,
    this.description,
    this.colorToken,
    this.unit,
    this.fromTemplate,
    this.reminderTime,
    this.isArchived = false,
    this.deletedAt,
    this.fields = const [],
    this.recordCount = 0,
    this.lastRecordAt,
    this.currentStreak = 0,
  });

  final String id;
  final String userId;
  final String name;
  final String? description;
  final String iconName;
  final String? colorToken;
  final String? unit;
  final TrackerFrequency frequency;
  final TrackerViewMode defaultView;
  final String? fromTemplate;

  /// Jam pengingat harian `HH:mm` (opsional).
  final String? reminderTime;
  final bool isArchived;
  final DateTime? deletedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<TrackerField> fields;
  final int recordCount;
  final DateTime? lastRecordAt;
  final int currentStreak;

  bool get isDeleted => deletedAt != null;

  bool get hasDateField => fields.any(
    (f) => f.type == TrackerFieldType.tanggal || f.type == TrackerFieldType.waktu,
  );

  List<TrackerField> get numericFields =>
      fields.where((f) => f.type.isNumeric).toList();

  Tracker copyWith({
    String? name,
    String? description,
    bool clearDescription = false,
    String? iconName,
    String? colorToken,
    String? unit,
    bool clearUnit = false,
    TrackerFrequency? frequency,
    TrackerViewMode? defaultView,
    String? fromTemplate,
    String? reminderTime,
    bool clearReminderTime = false,
    bool? isArchived,
    DateTime? deletedAt,
    bool clearDeletedAt = false,
    DateTime? updatedAt,
    List<TrackerField>? fields,
    int? recordCount,
    DateTime? lastRecordAt,
    int? currentStreak,
  }) {
    return Tracker(
      id: id,
      userId: userId,
      name: name ?? this.name,
      description:
          clearDescription ? null : (description ?? this.description),
      iconName: iconName ?? this.iconName,
      colorToken: colorToken ?? this.colorToken,
      unit: clearUnit ? null : (unit ?? this.unit),
      frequency: frequency ?? this.frequency,
      defaultView: defaultView ?? this.defaultView,
      fromTemplate: fromTemplate ?? this.fromTemplate,
      reminderTime:
          clearReminderTime ? null : (reminderTime ?? this.reminderTime),
      isArchived: isArchived ?? this.isArchived,
      deletedAt: clearDeletedAt ? null : (deletedAt ?? this.deletedAt),
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      fields: fields ?? this.fields,
      recordCount: recordCount ?? this.recordCount,
      lastRecordAt: lastRecordAt ?? this.lastRecordAt,
      currentStreak: currentStreak ?? this.currentStreak,
    );
  }
}

/// Nilai sel EAV (SDD 3.4.11).
class TrackerValue {
  const TrackerValue({
    required this.id,
    required this.recordId,
    required this.fieldId,
    this.textValue,
    this.numberValue,
    this.dateValue,
    this.fileValue,
    this.boolValue,
    this.multiValues,
  });

  final String id;
  final String recordId;
  final String fieldId;
  final String? textValue;
  final double? numberValue;
  final DateTime? dateValue;
  final String? fileValue;
  final bool? boolValue;
  final List<String>? multiValues;

  bool isEmptyFor(TrackerFieldType type) {
    return switch (type.slot) {
      EavStorageSlot.text => textValue == null || textValue!.trim().isEmpty,
      EavStorageSlot.number => numberValue == null,
      EavStorageSlot.date => dateValue == null,
      EavStorageSlot.file => fileValue == null || fileValue!.trim().isEmpty,
      EavStorageSlot.boolean => boolValue == null,
      EavStorageSlot.json => multiValues == null || multiValues!.isEmpty,
    };
  }

  String displayText(TrackerField field) {
    if (isEmptyFor(field.type)) return '-';
    return switch (field.type) {
      TrackerFieldType.teksPendek ||
      TrackerFieldType.teksPanjang ||
      TrackerFieldType.pilihanTunggal ||
      TrackerFieldType.tautan => textValue!,
      TrackerFieldType.bilanganBulat =>
        _withUnit(numberValue!.round().toString(), field.unit),
      TrackerFieldType.desimal => _withUnit(
        numberValue!
            .toStringAsFixed(2)
            .replaceFirst(RegExp(r'\.?0+$'), ''),
        field.unit,
      ),
      TrackerFieldType.mataUang => 'Rp ${numberValue!.round()}',
      TrackerFieldType.persentase =>
        '${numberValue!.toStringAsFixed(1).replaceFirst(RegExp(r'\.0$'), '')}%',
      TrackerFieldType.skala =>
        '${numberValue!.toStringAsFixed(1).replaceFirst(RegExp(r'\.0$'), '')}/${(field.maxValue ?? 5).round()}',
      TrackerFieldType.durasi => _formatMinutes(numberValue!.round()),
      TrackerFieldType.tanggal =>
        '${dateValue!.day.toString().padLeft(2, '0')}/${dateValue!.month.toString().padLeft(2, '0')}/${dateValue!.year}',
      TrackerFieldType.waktu =>
        '${dateValue!.hour.toString().padLeft(2, '0')}:${dateValue!.minute.toString().padLeft(2, '0')}',
      TrackerFieldType.kotakCentang => boolValue! ? 'Ya' : 'Tidak',
      TrackerFieldType.pilihanGanda => multiValues!.join(', '),
      TrackerFieldType.foto => 'Foto terlampir',
    };
  }

  static String _withUnit(String text, String? unit) =>
      unit == null || unit.trim().isEmpty ? text : '$text $unit';

  static String _formatMinutes(int total) {
    if (total < 60) return '$total mnt';
    final h = total ~/ 60;
    final m = total % 60;
    return m == 0 ? '$h jam' : '$h jam $m mnt';
  }
}

/// Baris catatan tracker (SDD 3.4.10).
class TrackerRecord {
  const TrackerRecord({
    required this.id,
    required this.trackerId,
    required this.recordedAt,
    required this.summaryTitle,
    required this.createdAt,
    required this.updatedAt,
    this.notes,
    this.isFavorite = false,
    this.deletedAt,
    this.values = const {},
  });

  final String id;
  final String trackerId;
  final DateTime recordedAt;
  final String summaryTitle;
  final String? notes;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// Map `fieldId -> TrackerValue`.
  final Map<String, TrackerValue> values;

  TrackerRecord copyWith({
    DateTime? recordedAt,
    String? summaryTitle,
    String? notes,
    bool clearNotes = false,
    bool? isFavorite,
    DateTime? updatedAt,
    Map<String, TrackerValue>? values,
  }) {
    return TrackerRecord(
      id: id,
      trackerId: trackerId,
      recordedAt: recordedAt ?? this.recordedAt,
      summaryTitle: summaryTitle ?? this.summaryTitle,
      notes: clearNotes ? null : (notes ?? this.notes),
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt,
      values: values ?? this.values,
    );
  }
}

/// Hasil agregasi per kolom (FR-TRK-03).
class TrackerFieldAggregation {
  const TrackerFieldAggregation({
    required this.fieldId,
    required this.fieldLabel,
    required this.fieldType,
    required this.totalRecords,
    required this.filledCount,
    this.unit,
    this.sum,
    this.avg,
    this.min,
    this.max,
    this.optionDistribution = const {},
  });

  final String fieldId;
  final String fieldLabel;
  final TrackerFieldType fieldType;
  final String? unit;
  final int totalRecords;
  final int filledCount;
  final double? sum;
  final double? avg;
  final double? min;
  final double? max;
  final Map<String, int> optionDistribution;

  double get fillRatePercent =>
      totalRecords == 0 ? 0 : (filledCount / totalRecords) * 100;
}

/// Filter & konfigurasi urutan pada layar tracker.
class TrackerFilter {
  const TrackerFilter({
    this.searchQuery = '',
    this.startDate,
    this.endDate,
    this.filterFieldId,
    this.optionValue,
    this.minNumber,
    this.maxNumber,
    this.favoritesOnly = false,
    this.sortFieldId,
    this.sortAscending = false,
  });

  final String searchQuery;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? filterFieldId;
  final String? optionValue;
  final double? minNumber;
  final double? maxNumber;
  final bool favoritesOnly;

  /// Null berarti urutkan berdasarkan `recordedAt`.
  final String? sortFieldId;
  final bool sortAscending;

  bool get isActive =>
      searchQuery.trim().isNotEmpty ||
      startDate != null ||
      endDate != null ||
      (filterFieldId != null &&
          (optionValue != null || minNumber != null || maxNumber != null)) ||
      favoritesOnly;

  TrackerFilter copyWith({
    String? searchQuery,
    DateTime? startDate,
    bool clearStartDate = false,
    DateTime? endDate,
    bool clearEndDate = false,
    String? filterFieldId,
    bool clearFilterField = false,
    String? optionValue,
    bool clearOptionValue = false,
    double? minNumber,
    bool clearMinNumber = false,
    double? maxNumber,
    bool clearMaxNumber = false,
    bool? favoritesOnly,
    String? sortFieldId,
    bool clearSortField = false,
    bool? sortAscending,
  }) {
    return TrackerFilter(
      searchQuery: searchQuery ?? this.searchQuery,
      startDate: clearStartDate ? null : (startDate ?? this.startDate),
      endDate: clearEndDate ? null : (endDate ?? this.endDate),
      filterFieldId:
          clearFilterField ? null : (filterFieldId ?? this.filterFieldId),
      optionValue:
          clearOptionValue ? null : (optionValue ?? this.optionValue),
      minNumber: clearMinNumber ? null : (minNumber ?? this.minNumber),
      maxNumber: clearMaxNumber ? null : (maxNumber ?? this.maxNumber),
      favoritesOnly: favoritesOnly ?? this.favoritesOnly,
      sortFieldId: clearSortField ? null : (sortFieldId ?? this.sortFieldId),
      sortAscending: sortAscending ?? this.sortAscending,
    );
  }

  Map<String, dynamic> toJson() => {
    'searchQuery': searchQuery,
    'startDate': startDate?.toIso8601String(),
    'endDate': endDate?.toIso8601String(),
    'filterFieldId': filterFieldId,
    'optionValue': optionValue,
    'minNumber': minNumber,
    'maxNumber': maxNumber,
    'favoritesOnly': favoritesOnly,
    'sortFieldId': sortFieldId,
    'sortAscending': sortAscending,
  };

  factory TrackerFilter.fromJson(Map<String, dynamic> json) {
    return TrackerFilter(
      searchQuery: json['searchQuery'] as String? ?? '',
      startDate: json['startDate'] != null
          ? DateTime.tryParse(json['startDate'] as String)
          : null,
      endDate: json['endDate'] != null
          ? DateTime.tryParse(json['endDate'] as String)
          : null,
      filterFieldId: json['filterFieldId'] as String?,
      optionValue: json['optionValue'] as String?,
      minNumber: (json['minNumber'] as num?)?.toDouble(),
      maxNumber: (json['maxNumber'] as num?)?.toDouble(),
      favoritesOnly: json['favoritesOnly'] as bool? ?? false,
      sortFieldId: json['sortFieldId'] as String?,
      sortAscending: json['sortAscending'] as bool? ?? false,
    );
  }
}

/// Tampilan & filter tersimpan per tracker (FR-TRK-03).
class SavedTrackerView {
  const SavedTrackerView({
    required this.id,
    required this.name,
    required this.viewMode,
    required this.filter,
    this.hiddenFieldIds = const [],
  });

  final String id;
  final String name;
  final TrackerViewMode viewMode;
  final TrackerFilter filter;
  final List<String> hiddenFieldIds;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'viewMode': viewMode.code,
    'filter': filter.toJson(),
    'hiddenFieldIds': hiddenFieldIds,
  };

  factory SavedTrackerView.fromJson(Map<String, dynamic> json) {
    return SavedTrackerView(
      id: json['id'] as String? ?? IdGenerator.uuidV4(),
      name: json['name'] as String? ?? 'Tampilan',
      viewMode: TrackerViewMode.fromCode(json['viewMode'] as String? ?? 'tabel'),
      filter: TrackerFilter.fromJson(
        (json['filter'] as Map<String, dynamic>?) ?? const {},
      ),
      hiddenFieldIds:
          (json['hiddenFieldIds'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
    );
  }
}

/// Validator skema & nilai EAV murni Dart (dipakai di UI & Repository — NFR-SAFE-09).
abstract final class TrackerValidator {
  static Map<String, String> validateSchema(Tracker tracker) {
    final errors = <String, String>{};
    final name = tracker.name.trim();
    if (name.isEmpty) {
      errors['name'] = 'Nama tracker wajib diisi.';
    } else if (name.length > 80) {
      errors['name'] = 'Nama tracker maksimal 80 karakter.';
    }
    if (tracker.fields.isEmpty) {
      errors['fields'] = 'Tambahkan minimal satu kolom pada tracker.';
      return errors;
    }

    final seenLabels = <String>{};
    for (var i = 0; i < tracker.fields.length; i++) {
      final field = tracker.fields[i];
      final label = field.label.trim();
      if (label.isEmpty) {
        errors['field_${field.id}'] = 'Nama kolom ke-${i + 1} wajib diisi.';
        continue;
      }
      if (label.length > 60) {
        errors['field_${field.id}'] = 'Nama kolom maksimal 60 karakter.';
      }
      final normalized = label.toLowerCase();
      if (!seenLabels.add(normalized)) {
        errors['field_${field.id}'] = 'Nama kolom "$label" duplikat.';
      }
      if (field.type.hasOptions && field.options.isEmpty) {
        errors['field_${field.id}'] =
            'Kolom "$label" memerlukan minimal satu opsi pilihan.';
      }
      if (field.minValue != null &&
          field.maxValue != null &&
          field.minValue! > field.maxValue!) {
        errors['field_${field.id}'] =
            'Nilai minimum kolom "$label" melebihi maksimum.';
      }
    }
    return errors;
  }

  static Map<String, String> validateRecord({
    required List<TrackerField> fields,
    required Map<String, TrackerValue> values,
  }) {
    final errors = <String, String>{};
    for (final field in fields) {
      final value = values[field.id];
      final isEmpty = value == null || value.isEmptyFor(field.type);
      if (field.isRequired && isEmpty) {
        if (field.type == TrackerFieldType.kotakCentang &&
            value?.boolValue == false) {
          errors[field.id] = _msg(field, '${field.label} wajib dicentang.');
        } else {
          errors[field.id] = _msg(field, '${field.label} wajib diisi.');
        }
        continue;
      }
      if (isEmpty) continue;

      switch (field.type) {
        case TrackerFieldType.bilanganBulat:
          final numVal = value.numberValue!;
          if (numVal != numVal.roundToDouble()) {
            errors[field.id] = _msg(
              field,
              '${field.label} harus berupa bilangan bulat.',
            );
          } else {
            final rangeErr = _checkRange(field, numVal);
            if (rangeErr != null) errors[field.id] = rangeErr;
          }
        case TrackerFieldType.desimal:
        case TrackerFieldType.mataUang:
        case TrackerFieldType.durasi:
        case TrackerFieldType.skala:
          final rangeErr = _checkRange(field, value.numberValue!);
          if (rangeErr != null) errors[field.id] = rangeErr;
        case TrackerFieldType.persentase:
          final numVal = value.numberValue!;
          if (numVal < (field.minValue ?? 0) ||
              numVal > (field.maxValue ?? 100)) {
            errors[field.id] = _msg(
              field,
              '${field.label} harus antara ${(field.minValue ?? 0)} dan ${(field.maxValue ?? 100)}%.',
            );
          }
        case TrackerFieldType.pilihanTunggal:
          if (field.options.isNotEmpty &&
              !field.options.contains(value.textValue)) {
            errors[field.id] = _msg(field, 'Pilihan pada ${field.label} tidak valid.');
          }
        case TrackerFieldType.pilihanGanda:
          if (field.options.isNotEmpty &&
              value.multiValues!.any((v) => !field.options.contains(v))) {
            errors[field.id] = _msg(field, 'Terdapat opsi tidak valid pada ${field.label}.');
          }
        case TrackerFieldType.tautan:
          final raw = value.textValue!.trim();
          final uri = Uri.tryParse(raw);
          if (uri == null ||
              !(uri.scheme == 'http' || uri.scheme == 'https') ||
              uri.host.isEmpty) {
            errors[field.id] = _msg(
              field,
              'Masukkan tautan valid (diawali http:// atau https://).',
            );
          }
        case TrackerFieldType.kotakCentang:
          if (field.isRequired && value.boolValue != true) {
            errors[field.id] = _msg(field, '${field.label} wajib dicentang.');
          }
        case TrackerFieldType.teksPendek:
        case TrackerFieldType.teksPanjang:
        case TrackerFieldType.tanggal:
        case TrackerFieldType.waktu:
        case TrackerFieldType.foto:
          break;
      }
    }
    return errors;
  }

  static String? _checkRange(TrackerField field, double value) {
    if (field.minValue != null && value < field.minValue!) {
      return _msg(field, '${field.label} minimal ${field.minValue}.');
    }
    if (field.maxValue != null && value > field.maxValue!) {
      return _msg(field, '${field.label} maksimal ${field.maxValue}.');
    }
    return null;
  }

  static String _msg(TrackerField field, String fallback) =>
      (field.errorMessage != null && field.errorMessage!.trim().isNotEmpty)
          ? field.errorMessage!.trim()
          : fallback;

  /// Membentuk ringkasan singkat satu baris dari nilai kolom pertama yang terisi.
  static String buildSummaryTitle(
    List<TrackerField> fields,
    Map<String, TrackerValue> values,
    DateTime recordedAt,
  ) {
    for (final field in fields) {
      if (field.type == TrackerFieldType.foto) continue;
      final v = values[field.id];
      if (v != null && !v.isEmptyFor(field.type)) {
        final text = v.displayText(field).trim();
        if (text.isNotEmpty) {
          return text.length > 100 ? '${text.substring(0, 97)}...' : text;
        }
      }
    }
    return 'Catatan ${recordedAt.day.toString().padLeft(2, '0')}/${recordedAt.month.toString().padLeft(2, '0')}/${recordedAt.year}';
  }
}

/// Template siap pakai Custom Tracker (7 template sesuai SRS FR-TRK-01 / PRD 4.6).
class TrackerTemplate {
  const TrackerTemplate({
    required this.key,
    required this.name,
    required this.description,
    required this.iconName,
    required this.frequency,
    required this.defaultView,
    required this.fields,
    this.unit,
  });

  final String key;
  final String name;
  final String description;
  final String iconName;
  final String? unit;
  final TrackerFrequency frequency;
  final TrackerViewMode defaultView;
  final List<TrackerFieldSpec> fields;

  Tracker instantiate({required String userId, DateTime? now}) {
    final ts = now ?? DateTime.now();
    final trackerId = IdGenerator.uuidV4();
    return Tracker(
      id: trackerId,
      userId: userId,
      name: name,
      description: description,
      iconName: iconName,
      unit: unit,
      frequency: frequency,
      defaultView: defaultView,
      fromTemplate: key,
      createdAt: ts,
      updatedAt: ts,
      fields: [
        for (var i = 0; i < fields.length; i++)
          TrackerField(
            id: IdGenerator.uuidV4(),
            trackerId: trackerId,
            label: fields[i].label,
            type: fields[i].type,
            isRequired: fields[i].isRequired,
            options: fields[i].options,
            minValue: fields[i].minValue,
            maxValue: fields[i].maxValue,
            unit: fields[i].unit,
            sortOrder: i,
          ),
      ],
    );
  }
}

class TrackerFieldSpec {
  const TrackerFieldSpec(
    this.label,
    this.type, {
    this.isRequired = false,
    this.options = const [],
    this.minValue,
    this.maxValue,
    this.unit,
  });

  final String label;
  final TrackerFieldType type;
  final bool isRequired;
  final List<String> options;
  final double? minValue;
  final double? maxValue;
  final String? unit;
}

abstract final class TrackerTemplates {
  static const List<TrackerTemplate> defaults = [
    TrackerTemplate(
      key: 'olahraga_harian',
      name: 'Olahraga Harian',
      description: 'Catat jenis latihan, durasi, dan jarak tempuh.',
      iconName: 'fitness_center',
      unit: 'mnt',
      frequency: TrackerFrequency.harian,
      defaultView: TrackerViewMode.tabel,
      fields: [
        TrackerFieldSpec(
          'Jenis Latihan',
          TrackerFieldType.pilihanTunggal,
          isRequired: true,
          options: ['Lari', 'Sepeda', 'Renang', 'Gym', 'Jalan Kaki', 'Yoga'],
        ),
        TrackerFieldSpec('Durasi', TrackerFieldType.durasi, isRequired: true, minValue: 1, unit: 'mnt'),
        TrackerFieldSpec('Jarak', TrackerFieldType.desimal, minValue: 0, unit: 'km'),
        TrackerFieldSpec('Catatan', TrackerFieldType.teksPanjang),
      ],
    ),
    TrackerTemplate(
      key: 'minum_air',
      name: 'Minum Air',
      description: 'Pantau asupan air putih harian.',
      iconName: 'water_drop',
      unit: 'gelas',
      frequency: TrackerFrequency.harian,
      defaultView: TrackerViewMode.grafik,
      fields: [
        TrackerFieldSpec('Jumlah Gelas', TrackerFieldType.bilanganBulat, isRequired: true, minValue: 1, unit: 'gelas'),
        TrackerFieldSpec('Volume', TrackerFieldType.bilanganBulat, minValue: 0, unit: 'ml'),
      ],
    ),
    TrackerTemplate(
      key: 'waktu_tidur',
      name: 'Waktu Tidur',
      description: 'Pantau durasi dan kualitas tidur malam.',
      iconName: 'bedtime',
      unit: 'jam',
      frequency: TrackerFrequency.harian,
      defaultView: TrackerViewMode.tabel,
      fields: [
        TrackerFieldSpec('Jam Tidur', TrackerFieldType.waktu, isRequired: true),
        TrackerFieldSpec('Jam Bangun', TrackerFieldType.waktu, isRequired: true),
        TrackerFieldSpec('Durasi Tidur', TrackerFieldType.desimal, isRequired: true, minValue: 0, maxValue: 24, unit: 'jam'),
        TrackerFieldSpec('Kualitas', TrackerFieldType.skala, minValue: 1, maxValue: 5),
      ],
    ),
    TrackerTemplate(
      key: 'bacaan',
      name: 'Bacaan',
      description: 'Lacak buku yang dibaca beserta halaman dan penilaian.',
      iconName: 'menu_book',
      unit: 'hal',
      frequency: TrackerFrequency.bebas,
      defaultView: TrackerViewMode.kartu,
      fields: [
        TrackerFieldSpec('Judul Buku', TrackerFieldType.teksPendek, isRequired: true),
        TrackerFieldSpec('Halaman Dibaca', TrackerFieldType.bilanganBulat, minValue: 0, unit: 'hal'),
        TrackerFieldSpec('Status', TrackerFieldType.pilihanTunggal, options: ['Ingin Baca', 'Sedang Baca', 'Selesai']),
        TrackerFieldSpec('Penilaian', TrackerFieldType.skala, minValue: 1, maxValue: 5),
        TrackerFieldSpec('Ringkasan', TrackerFieldType.teksPanjang),
      ],
    ),
    TrackerTemplate(
      key: 'belajar',
      name: 'Belajar',
      description: 'Catat mata kuliah, durasi fokus, dan progres.',
      iconName: 'school',
      unit: 'mnt',
      frequency: TrackerFrequency.harian,
      defaultView: TrackerViewMode.tabel,
      fields: [
        TrackerFieldSpec('Mata Kuliah / Topik', TrackerFieldType.teksPendek, isRequired: true),
        TrackerFieldSpec('Durasi', TrackerFieldType.durasi, isRequired: true, minValue: 1, unit: 'mnt'),
        TrackerFieldSpec('Tingkat Pemahaman', TrackerFieldType.persentase, minValue: 0, maxValue: 100),
        TrackerFieldSpec('Selesai Target', TrackerFieldType.kotakCentang),
        TrackerFieldSpec('Catatan', TrackerFieldType.teksPanjang),
      ],
    ),
    TrackerTemplate(
      key: 'suasana_hati',
      name: 'Suasana Hati',
      description: 'Refleksi mood dan pemicu harian.',
      iconName: 'mood',
      frequency: TrackerFrequency.harian,
      defaultView: TrackerViewMode.kalender,
      fields: [
        TrackerFieldSpec(
          'Mood',
          TrackerFieldType.pilihanTunggal,
          isRequired: true,
          options: ['Sangat Baik', 'Baik', 'Biasa', 'Lelah', 'Stres'],
        ),
        TrackerFieldSpec('Skor Energi', TrackerFieldType.skala, minValue: 1, maxValue: 5),
        TrackerFieldSpec(
          'Aktivitas',
          TrackerFieldType.pilihanGanda,
          options: ['Kuliah', 'Olahraga', 'Istirahat', 'Sosial', 'Kerja'],
        ),
        TrackerFieldSpec('Jurnal Singkat', TrackerFieldType.teksPanjang),
      ],
    ),
    TrackerTemplate(
      key: 'berat_badan',
      name: 'Berat Badan',
      description: 'Catat perkembangan berat badan berkala.',
      iconName: 'monitor_weight',
      unit: 'kg',
      frequency: TrackerFrequency.bebas,
      defaultView: TrackerViewMode.grafik,
      fields: [
        TrackerFieldSpec('Berat', TrackerFieldType.desimal, isRequired: true, minValue: 10, maxValue: 400, unit: 'kg'),
        TrackerFieldSpec('Catatan', TrackerFieldType.teksPendek),
      ],
    ),
  ];
}

/// Kontrak generik EAV (SDD 4.1 Class Diagram).
abstract interface class EavRepository<T> {
  Future<void> save(T entity);
  Future<T?> getById(String id);
  Future<double?> aggregate(String fieldId, AggregationOp op);
}

/// Kontrak repository Custom Tracker (Domain Layer, pure Dart).
abstract interface class TrackerRepository implements EavRepository<Tracker> {
  Future<List<Tracker>> getAllActive({required String userId});
  Future<List<Tracker>> getDeletedTrash({required String userId});
  Future<int> purgeExpiredTrash({required String userId, required DateTime now});
  Future<bool> fieldHasValues(String fieldId);
  Future<void> saveSchema(Tracker tracker);
  Future<void> softDeleteTracker(String trackerId, DateTime now);
  Future<void> restoreTracker(String trackerId);
  Future<void> permanentlyDeleteTracker(String trackerId);
  Future<List<TrackerRecord>> getRecords({
    required String trackerId,
    required List<TrackerField> fields,
    TrackerFilter filter = const TrackerFilter(),
    int limit = 50,
    int offset = 0,
  });
  Future<int> countRecords(String trackerId);
  Future<TrackerRecord?> getLatestRecord({
    required String trackerId,
    required List<TrackerField> fields,
  });
  Future<void> saveRecord({
    required Tracker tracker,
    required TrackerRecord record,
  });
  Future<void> deleteRecords(List<String> recordIds);
  Future<void> toggleFavorite(String recordId, bool isFavorite);
  Future<List<TrackerFieldAggregation>> computeAggregations({
    required String trackerId,
    required List<TrackerField> fields,
  });
  Future<List<SavedTrackerView>> getSavedViews(String trackerId);
  Future<void> saveSavedViews(String trackerId, List<SavedTrackerView> views);
}
