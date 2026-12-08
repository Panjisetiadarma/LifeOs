import 'package:flutter/material.dart';

/// Placeholder tema aplikasi LifeOS.
///
/// CATATAN PENTING:
/// Tema warna final, tipografi kustom, dan varian gaya visual (mis. Modern /
/// 8-bit Pixel) ditunda sampai pemilik produk memberikan spesifikasi lanjutan.
/// Jangan mengunci warna hex di dalam widget fitur; selalu rujuk ke token di
/// file ini melalui `Theme.of(context)`.
abstract final class AppTheme {
  static ThemeData get lightPlaceholder => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
  );

  static ThemeData get darkPlaceholder => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
  );
}
