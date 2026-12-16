import 'package:flutter/material.dart';

/// Pemetaan aman nama ikon (string tersimpan di DB) ke [IconData] Material.
abstract final class AppIcons {
  static const Map<String, IconData> trackerIcons = {
    'table_chart': Icons.table_chart_outlined,
    'fitness_center': Icons.fitness_center_outlined,
    'water_drop': Icons.water_drop_outlined,
    'bedtime': Icons.bedtime_outlined,
    'menu_book': Icons.menu_book_outlined,
    'school': Icons.school_outlined,
    'mood': Icons.mood_outlined,
    'monitor_weight': Icons.monitor_weight_outlined,
    'directions_run': Icons.directions_run_outlined,
    'restaurant': Icons.restaurant_outlined,
    'local_cafe': Icons.local_cafe_outlined,
    'savings': Icons.savings_outlined,
    'code': Icons.code_outlined,
    'music_note': Icons.music_note_outlined,
    'movie': Icons.movie_outlined,
    'favorite': Icons.favorite_outline,
    'check_circle': Icons.check_circle_outline,
    'star': Icons.star_outline,
    'work': Icons.work_outline,
    'timer': Icons.timer_outlined,
  };

  static IconData fromName(String name) =>
      trackerIcons[name] ?? Icons.table_chart_outlined;
}
