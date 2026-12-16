import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lifeos/app.dart';
import 'package:lifeos/core/database/app_database.dart';
import 'package:lifeos/core/di/providers.dart';

void main() {
  testWidgets('LifeOsApp menampilkan 5 tab navigasi dan modul Panji aktif', (
    WidgetTester tester,
  ) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await db.ensureDefaultLocalUser();
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const LifeOsApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Keuangan'), findsOneWidget);
    expect(find.text('Jadwal'), findsOneWidget);
    expect(find.text('Tracker'), findsOneWidget);
    expect(find.text('Target'), findsOneWidget);

    await tester.tap(find.text('Tracker'));
    await tester.pumpAndSettle();
    expect(find.text('Template Siap Pakai'), findsOneWidget);
    expect(find.text('Olahraga Harian'), findsOneWidget);

    await tester.tap(find.text('Jadwal'));
    await tester.pumpAndSettle();
    expect(find.text('Harian'), findsOneWidget);
    expect(find.text('Mingguan'), findsOneWidget);
    expect(find.text('Kalender'), findsOneWidget);

    await tester.tap(find.text('Target'));
    await tester.pumpAndSettle();
    expect(find.text('Aktif'), findsOneWidget);
    expect(find.text('Tercapai'), findsOneWidget);
  });
}
