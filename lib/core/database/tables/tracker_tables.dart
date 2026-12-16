import 'package:drift/drift.dart';

import 'core_tables.dart';

/// Tabel `trackers` — metadata skema Custom Tracker (SDD 3.4.8).
class Trackers extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get namaTracker => text().withLength(min: 1, max: 80)();
  TextColumn get deskripsi => text().withLength(max: 255).nullable()();
  TextColumn get ikon => text().withLength(max: 32).withDefault(const Constant('table_chart'))();
  TextColumn get warna => text().withLength(max: 32).nullable()();
  TextColumn get satuan => text().withLength(max: 24).nullable()();
  TextColumn get frekuensi =>
      text().withLength(max: 16).withDefault(const Constant('bebas'))();
  TextColumn get jenisTampilan =>
      text().withLength(max: 16).withDefault(const Constant('tabel'))();
  TextColumn get dariTemplate => text().withLength(max: 40).nullable()();
  TextColumn get jamPengingat => text().withLength(max: 8).nullable()();
  BoolColumn get diarsipkan => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Tabel `tracker_fields` — definisi kolom dinamis (SDD 3.4.9).
class TrackerFields extends Table {
  TextColumn get id => text()();
  TextColumn get trackerId =>
      text().references(Trackers, #id, onDelete: KeyAction.cascade)();
  TextColumn get label => text().withLength(min: 1, max: 60)();
  TextColumn get tipeKolom => text().withLength(max: 24)();
  BoolColumn get wajib => boolean().withDefault(const Constant(false))();
  TextColumn get opsi => text().nullable()();
  TextColumn get nilaiDefault => text().withLength(max: 160).nullable()();
  RealColumn get nilaiMinimum => real().nullable()();
  RealColumn get nilaiMaksimum => real().nullable()();
  TextColumn get satuan => text().withLength(max: 24).nullable()();
  TextColumn get teksBantuan => text().withLength(max: 160).nullable()();
  TextColumn get pesanKesalahan => text().withLength(max: 160).nullable()();
  IntColumn get urutan => integer()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Tabel `tracker_records` — baris catatan tracker (SDD 3.4.10).
class TrackerRecords extends Table {
  TextColumn get id => text()();
  TextColumn get trackerId =>
      text().references(Trackers, #id, onDelete: KeyAction.cascade)();
  TextColumn get waktu => text()();
  TextColumn get judulRingkas => text().withLength(max: 120)();
  TextColumn get catatan => text().withLength(max: 500).nullable()();
  BoolColumn get favorit => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Tabel `tracker_values` — nilai sel pola EAV (SDD 3.4.11).
class TrackerValues extends Table {
  TextColumn get id => text()();
  TextColumn get recordId =>
      text().references(TrackerRecords, #id, onDelete: KeyAction.cascade)();
  TextColumn get fieldId =>
      text().references(TrackerFields, #id, onDelete: KeyAction.cascade)();
  TextColumn get nilaiTeks => text().nullable()();
  RealColumn get nilaiAngka => real().nullable()();
  TextColumn get nilaiTanggal => text().nullable()();
  TextColumn get nilaiBerkas => text().withLength(max: 255).nullable()();
  BoolColumn get nilaiBool => boolean().nullable()();
  TextColumn get nilaiJson => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
