import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'id_generator.dart';

/// Menyimpan salinan lampiran gambar ke folder privat aplikasi dengan nama
/// file teracak (SDD 6.4).
abstract final class AttachmentStorage {
  static Future<String> persistImage(String sourcePath) async {
    final source = File(sourcePath);
    final dir = await getApplicationDocumentsDirectory();
    final folder = Directory(p.join(dir.path, 'attachments'));
    if (!await folder.exists()) {
      await folder.create(recursive: true);
    }
    final ext = p.extension(sourcePath).toLowerCase();
    final safeExt = (ext == '.png' || ext == '.webp' || ext == '.jpeg' || ext == '.jpg')
        ? ext
        : '.jpg';
    final targetPath = p.join(folder.path, '${IdGenerator.uuidV4()}$safeExt');
    await source.copy(targetPath);
    return targetPath;
  }
}
