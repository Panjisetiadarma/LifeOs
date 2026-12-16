import 'dart:math';

/// Generator UUID v4 (RFC 4122) murni Dart berbasis [Random.secure]
/// dan penghasil ID notifikasi integer deterministik dari `referenceId`.
abstract final class IdGenerator {
  static final Random _secureRandom = Random.secure();

  /// Menghasilkan string UUID v4 standar (`xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx`).
  static String uuidV4() {
    final bytes = List<int>.generate(16, (_) => _secureRandom.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;

    String hex(int value) => value.toRadixString(16).padLeft(2, '0');
    final buffer = StringBuffer();
    for (var i = 0; i < 16; i++) {
      if (i == 4 || i == 6 || i == 8 || i == 10) {
        buffer.write('-');
      }
      buffer.write(hex(bytes[i]));
    }
    return buffer.toString();
  }

  /// Menghasilkan kunci AES-256 acak 32 byte dalam format hex (64 karakter).
  static String randomHexKey32() {
    final buffer = StringBuffer();
    for (var i = 0; i < 32; i++) {
      buffer.write(_secureRandom.nextInt(256).toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }

  /// Menghasilkan ID integer 31-bit non-negatif yang stabil dari [referenceId]
  /// agar penjadwalan ulang notifikasi tidak menimbulkan duplikasi (SDD 6.7).
  static int stableNotificationId(String referenceId) {
    var hash = 0x811c9dc5;
    for (final unit in referenceId.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0x7fffffff;
    }
    return hash == 0 ? 1 : hash;
  }
}
