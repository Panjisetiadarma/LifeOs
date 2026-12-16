import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../utils/id_generator.dart';

/// Pengelola kunci enkripsi AES-256 (32 byte) berbasis Android Keystore
/// via `flutter_secure_storage` (NFR-SAFE-02, SDD 6.4).
///
/// Kunci tidak pernah ditulis ke `lifeos.db`, `SharedPreferences`, atau log.
class DatabaseKeyService {
  DatabaseKeyService({FlutterSecureStorage? storage})
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(resetOnError: true),
          );

  static const String _dbKeyStorageKey = 'lifeos_db_aes256_hex_key_v1';

  final FlutterSecureStorage _storage;

  /// Membaca kunci AES-256 hex (64 karakter) dari penyimpanan aman, atau
  /// membuatnya secara acak bila belum ada.
  ///
  /// TODO(fariel): Setelah modul Auth selesai, gerbangi pemanggilan ini
  /// di balik verifikasi PIN/biometrik dan lepaskan kunci saat auto-lock.
  Future<String> getOrCreateDatabaseKey() async {
    final existing = await _storage.read(key: _dbKeyStorageKey);
    if (existing != null && existing.length == 64) {
      return existing;
    }
    final created = IdGenerator.randomHexKey32();
    await _storage.write(key: _dbKeyStorageKey, value: created);
    return created;
  }

  Future<bool> hasDatabaseKey() async {
    final existing = await _storage.read(key: _dbKeyStorageKey);
    return existing != null && existing.length == 64;
  }
}
