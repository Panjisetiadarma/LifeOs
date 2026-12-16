import 'package:flutter/material.dart';

/// Placeholder tema aplikasi LifeOS.
///
/// CATATAN PENTING:
/// Tema warna final, tipografi kustom, dan varian gaya visual (mis. Modern /
/// 8-bit Pixel) ditunda sampai pemilik produk memberikan spesifikasi lanjutan.
/// Jangan mengunci warna hex di dalam widget fitur; selalu rujuk ke token di
/// file ini melalui `Theme.of(context)`.
abstract final class AppTheme {
  static ThemeData get lightPlaceholder => _buildBase(Brightness.light);

  static ThemeData get darkPlaceholder => _buildBase(Brightness.dark);

  static ThemeData _buildBase(Brightness brightness) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      visualDensity: VisualDensity.standard,
    );
    return base.copyWith(
      materialTapTargetSize: MaterialTapTargetSize.padded,
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
        isDense: false,
      ),
      cardTheme: const CardThemeData(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(minimumSize: const Size(48, 48)),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(minimumSize: const Size(48, 48)),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(minimumSize: const Size(48, 48)),
      ),
    );
  }

  /// Palet aksen grafik sementara yang diturunkan langsung dari [ColorScheme]
  /// (tanpa literal hex). Otomatis mengikuti tema final saat ditambahkan nanti.
  static Color chartAccentAt(ColorScheme scheme, int index) {
    final palette = [
      scheme.primary,
      scheme.secondary,
      scheme.tertiary,
      scheme.primaryContainer,
      scheme.secondaryContainer,
      scheme.tertiaryContainer,
    ];
    return palette[index.abs() % palette.length];
  }
}
