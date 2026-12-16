import 'package:drift/drift.dart';

/// Tabel `users` (SDD 3.4.1 + SRS Entitas Pengguna).
class Users extends Table {
  TextColumn get id => text()();
  TextColumn get nama => text().withLength(min: 1, max: 100)();
  TextColumn get email => text().withLength(max: 120).nullable().unique()();
  TextColumn get programStudi => text().withLength(max: 80).nullable()();
  IntColumn get semester => integer().nullable()();
  TextColumn get foto => text().withLength(max: 255).nullable()();
  TextColumn get hashPin => text().withLength(max: 255)();
  TextColumn get saltPin => text().withLength(max: 64)();
  BoolColumn get biometrikAktif => boolean().withDefault(const Constant(false))();
  TextColumn get mataUang => text().withLength(max: 8).withDefault(const Constant('IDR'))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Tabel `wallets` (SDD 3.4.2).
class Wallets extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get namaDompet => text().withLength(min: 1, max: 60)();
  TextColumn get jenis => text().withLength(max: 16)();
  RealColumn get saldoAwal => real().withDefault(const Constant(0))();
  TextColumn get ikon => text().withLength(max: 32).nullable()();
  TextColumn get warna => text().withLength(max: 32).nullable()();
  BoolColumn get diarsipkan => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Tabel `categories` (SDD 3.4.3).
class Categories extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get namaKategori => text().withLength(min: 1, max: 60)();
  TextColumn get tipe => text().withLength(max: 12)();
  TextColumn get ikon => text().withLength(max: 32).nullable()();
  TextColumn get warna => text().withLength(max: 32).nullable()();
  TextColumn get idInduk => text().nullable()();
  IntColumn get urutan => integer().withDefault(const Constant(0))();
  BoolColumn get bawaan => boolean().withDefault(const Constant(false))();
  BoolColumn get diarsipkan => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Tabel `budgets` (SDD 3.4.5).
class Budgets extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get categoryId => text().references(Categories, #id)();
  RealColumn get plafon => real()();
  TextColumn get periode => text().withLength(max: 16)();
  TextColumn get berlakuDari => text()();
  TextColumn get berlakuSampai => text()();
  RealColumn get terpakai => real().withDefault(const Constant(0))();
  BoolColumn get berulang => boolean().withDefault(const Constant(false))();
  TextColumn get statusAmbang =>
      text().withLength(max: 16).withDefault(const Constant('aman'))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Tabel `transactions` (SDD 3.4.4 + FR-FIN-03 transfer berpasangan).
class Transactions extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get walletId => text().references(Wallets, #id)();
  TextColumn get categoryId => text().nullable().references(Categories, #id)();
  TextColumn get tipe => text().withLength(max: 20)();
  RealColumn get nominal =>
      real().check(const CustomExpression<bool>('nominal > 0'))();
  TextColumn get tanggal => text()();
  TextColumn get catatan => text().withLength(max: 255).nullable()();
  TextColumn get lampiran => text().withLength(max: 255).nullable()();
  TextColumn get idPasangan => text().nullable()();
  TextColumn get anggaranId => text().nullable().references(Budgets, #id)();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Tabel `schedules` (SDD 3.4.6 + FR-SCH-01).
class Schedules extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get judul => text().withLength(min: 1, max: 120)();
  TextColumn get kategoriJadwal =>
      text().withLength(max: 20).withDefault(const Constant('pribadi'))();
  TextColumn get mulai => text()();
  TextColumn get selesai => text()();
  IntColumn get durasiMenit => integer().withDefault(const Constant(60))();
  TextColumn get lokasi => text().withLength(max: 120).nullable()();
  TextColumn get catatan => text().withLength(max: 255).nullable()();
  TextColumn get prioritas =>
      text().withLength(max: 12).withDefault(const Constant('sedang'))();
  TextColumn get polaUlang =>
      text().withLength(max: 20).withDefault(const Constant('sekali'))();
  TextColumn get hariUlang => text().withLength(max: 32).nullable()();
  TextColumn get sampaiTanggal => text().nullable()();
  IntColumn get pengingatMenit => integer().withDefault(const Constant(15))();
  TextColumn get status =>
      text().withLength(max: 16).withDefault(const Constant('aktif'))();
  TextColumn get idRangkaian => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Tabel `goals` (SDD 3.4.7 + FR-GOAL-01).
class Goals extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get judul => text().withLength(min: 1, max: 120)();
  TextColumn get deskripsi => text().withLength(max: 500).nullable()();
  TextColumn get kategoriTarget =>
      text().withLength(max: 20).withDefault(const Constant('pribadi'))();
  TextColumn get tipeNilai => text().withLength(max: 16)();
  RealColumn get nilaiAwal => real().withDefault(const Constant(0))();
  RealColumn get targetNilai => real()();
  RealColumn get tercapai => real().withDefault(const Constant(0))();
  TextColumn get satuan => text().withLength(max: 32).withDefault(const Constant(''))();
  TextColumn get tanggalMulai => text()();
  TextColumn get tenggat => text().nullable()();
  TextColumn get sumberProgres =>
      text().withLength(max: 16).withDefault(const Constant('manual'))();
  TextColumn get idReferensi => text().nullable()();
  TextColumn get idFieldReferensi => text().nullable()();
  TextColumn get milestone => text().nullable()();
  TextColumn get habitDates => text().nullable()();
  TextColumn get status =>
      text().withLength(max: 16).withDefault(const Constant('aktif'))();
  TextColumn get tanggalSelesai => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Tabel `notifications` (SDD 3.4.12 + FR-NOTIF-01).
class Notifications extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get judul => text().withLength(max: 120)();
  TextColumn get isi => text().withLength(max: 255)();
  TextColumn get jenis => text().withLength(max: 24)();
  TextColumn get jadwalTerbit => text()();
  TextColumn get referensiId => text().nullable()();
  TextColumn get status =>
      text().withLength(max: 16).withDefault(const Constant('menunggu'))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Tabel `app_settings` (SDD 3.4.13).
class AppSettings extends Table {
  TextColumn get kunci => text().withLength(max: 80)();
  TextColumn get nilai => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column<Object>> get primaryKey => {kunci};
}
