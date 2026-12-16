import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../constants/app_constants.dart';
import 'tables/core_tables.dart';
import 'tables/tracker_tables.dart';

part 'app_database.g.dart';

/// Basis data lokal hibrida LifeOS (`lifeos.db`) menggunakan Drift + SQLCipher AES-256.
///
/// - 9 tabel relasional tetap (`core_tables.dart`)
/// - 4 tabel pola EAV untuk Custom Tracker (`tracker_tables.dart`)
/// - 8 indeks kinerja (SDD 3.5)
/// - `PRAGMA foreign_keys = ON` dan `PRAGMA journal_mode = WAL`
@DriftDatabase(
  tables: [
    Users,
    Wallets,
    Categories,
    Budgets,
    Transactions,
    Schedules,
    Goals,
    Notifications,
    AppSettings,
    Trackers,
    TrackerFields,
    TrackerRecords,
    TrackerValues,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase._(super.executor, {this.databaseFilePath});

  /// Membuka `lifeos.db` terenkripsi pada background isolate memakai kunci
  /// 32-byte hex dari [DatabaseKeyService].
  static Future<AppDatabase> openEncrypted({required String hexKey}) async {
    assert(
      RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(hexKey),
      'Kunci database harus 64 karakter hex (32 byte).',
    );
    final dir = await getApplicationDocumentsDirectory();
    final dbFile = File(p.join(dir.path, 'lifeos.db'));

    final executor = NativeDatabase.createInBackground(
      dbFile,
      setup: (rawDb) {
        final cipherVersion = rawDb.select('PRAGMA cipher_version;');
        if (cipherVersion.isEmpty) {
          throw StateError(
            'Enkripsi SQLCipher tidak aktif pada pustaka sqlite3 yang dimuat.',
          );
        }
        rawDb.execute("PRAGMA key = \"x'$hexKey'\";");
        // Uji integritas kunci (SDD 4.5).
        rawDb.select('SELECT count(*) FROM sqlite_master;');
        rawDb.execute('PRAGMA journal_mode = WAL;');
        rawDb.execute('PRAGMA foreign_keys = ON;');
      },
    );

    final db = AppDatabase._(executor, databaseFilePath: dbFile.path);
    await db.ensureDefaultLocalUser();
    return db;
  }

  /// Konstruktor khusus pengujian dengan basis data dalam memori (SDD 7.1).
  factory AppDatabase.forTesting(QueryExecutor executor) {
    return AppDatabase._(executor);
  }

  final String? databaseFilePath;

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _createIndexes();
    },
    onUpgrade: (m, from, to) async {
      // NFR-SAFE-10: Cadangkan berkas DB terenkripsi sebelum migrasi skema.
      await _backupBeforeMigration(from: from, to: to);
      await _createIndexes();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await customStatement('PRAGMA journal_mode = WAL');
    },
  );

  Future<void> _createIndexes() async {
    const statements = [
      'CREATE INDEX IF NOT EXISTS idx_trx_tanggal ON transactions (tanggal, wallet_id)',
      'CREATE INDEX IF NOT EXISTS idx_trx_kategori ON transactions (category_id, tipe)',
      'CREATE INDEX IF NOT EXISTS idx_budget_periode ON budgets (category_id, periode)',
      'CREATE INDEX IF NOT EXISTS idx_sched_mulai ON schedules (mulai, status)',
      'CREATE INDEX IF NOT EXISTS idx_rec_tracker ON tracker_records (tracker_id, waktu)',
      'CREATE INDEX IF NOT EXISTS idx_val_pair ON tracker_values (record_id, field_id)',
      'CREATE INDEX IF NOT EXISTS idx_val_field ON tracker_values (field_id, nilai_angka)',
      'CREATE INDEX IF NOT EXISTS idx_notif_jadwal ON notifications (jadwal_terbit, status)',
    ];
    for (final sql in statements) {
      await customStatement(sql);
    }
  }

  Future<void> _backupBeforeMigration({
    required int from,
    required int to,
  }) async {
    final path = databaseFilePath;
    if (path == null) return;
    final source = File(path);
    if (!await source.exists()) return;
    final backupDir = Directory(p.join(p.dirname(path), 'migration_backups'));
    if (!await backupDir.exists()) {
      await backupDir.create(recursive: true);
    }
    final stamp = DateTime.now().toIso8601String().replaceAll(':', '-');
    final target = File(
      p.join(backupDir.path, 'lifeos_pre_v${from}_to_v${to}_$stamp.db'),
    );
    await source.copy(target.path);
  }

  /// Memastikan ada satu baris pengguna lokal awal sebelum modul Auth (Fariel)
  /// selesai dibangun agar constraint foreign key (`user_id`) tetap valid.
  ///
  /// TODO(fariel): Hapus/ganti pemanggilan ini setelah alur Onboarding & Auth
  /// menyediakan pengguna terautentikasi.
  Future<void> ensureDefaultLocalUser() async {
    final existing = await (select(users)..limit(1)).getSingleOrNull();
    if (existing != null) return;
    final now = DateTime.now().toIso8601String();
    await into(users).insertOnConflictUpdate(
      UsersCompanion.insert(
        id: AppConstants.defaultLocalUserId,
        nama: 'Pengguna Lokal',
        hashPin: '',
        saltPin: '',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Helper baca `app_settings`.
  Future<String?> readSetting(String key) async {
    final row =
        await (select(appSettings)..where((t) => t.kunci.equals(key)))
            .getSingleOrNull();
    return row?.nilai;
  }

  /// Helper tulis `app_settings`.
  Future<void> writeSetting(String key, String value) async {
    await into(appSettings).insertOnConflictUpdate(
      AppSettingsCompanion.insert(
        kunci: key,
        nilai: value,
        updatedAt: DateTime.now().toIso8601String(),
      ),
    );
  }

  /// Helper hapus `app_settings`.
  Future<void> deleteSetting(String key) async {
    await (delete(appSettings)..where((t) => t.kunci.equals(key))).go();
  }
}
