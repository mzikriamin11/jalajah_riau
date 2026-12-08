import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jelajah_riau/data/wilayah_data.dart';
import 'package:jelajah_riau/main.dart';
import 'package:jelajah_riau/screens/detail_screen.dart';

void main() {
  testWidgets('Daftar 12 wilayah tampil dan navigasi ke DetailScreen bekerja', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const JelajahRiauApp());

    // Pastikan AppBar dan jumlah data 12 wilayah
    expect(find.text('Jelajah Riau'), findsOneWidget);
    expect(daftarWilayah.length, 12);

    // Gulir ke Kota Pekanbaru lalu tekan untuk navigasi
    await tester.scrollUntilVisible(
      find.text('Kota Pekanbaru'),
      300,
      scrollable: find.byType(Scrollable),
    );
    await tester.tap(find.text('Kota Pekanbaru'));
    await tester.pumpAndSettle();

    // Pastikan DetailScreen terbuka dan menampilkan data BPS
    expect(find.byType(DetailScreen), findsOneWidget);
    expect(find.text('Pekanbaru'), findsOneWidget);
    expect(find.text('638,33 km²'), findsOneWidget);
    expect(find.text('15 kecamatan'), findsOneWidget);

    // Uji SwitchListTile "Tandai favorit" dengan state lokal
    final switchFinder = find.byType(SwitchListTile);
    expect(switchFinder, findsOneWidget);
    expect(tester.widget<SwitchListTile>(switchFinder).value, isFalse);

    await tester.tap(switchFinder);
    await tester.pump();
    expect(tester.widget<SwitchListTile>(switchFinder).value, isTrue);
  });

  testWidgets('DetailScreen responsif tanpa overflow di mode potret dan lanskap', (
    WidgetTester tester,
  ) async {
    final wilayah = daftarWilayah.first;

    // Mode potret (< 600 px): satu kolom tanpa Expanded
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(useMaterial3: true),
        home: DetailScreen(wilayah: wilayah),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(Expanded), findsNothing);
    expect(tester.takeException(), isNull);

    // Mode lanskap (>= 600 px, tinggi pendek): dua kolom dengan 2 Expanded tanpa overflow
    tester.view.physicalSize = const Size(844, 360);
    tester.view.devicePixelRatio = 1.0;
    await tester.pumpAndSettle();

    expect(find.byType(Expanded), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });
}
