import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tubes_sahabatwarga_707012400068/main.dart';

void main() {
  testWidgets('laporan yang dikirim muncul di beranda dan riwayat', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Laporan terbaru'), findsOneWidget);
    expect(find.textContaining('Belum ada laporan.'), findsOneWidget);

    await tester.tap(find.text('Laporkan'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('judul-laporan')),
      'Pencurian sepeda',
    );
    await tester.enterText(
      find.byKey(const ValueKey('lokasi-laporan')),
      'Ilir Barat I, Palembang',
    );
    await tester.enterText(
      find.byKey(const ValueKey('deskripsi-laporan')),
      'Sepeda hilang dari halaman rumah pada malam hari.',
    );
    await tester.ensureVisible(find.text('Kirim laporan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kirim laporan'));
    await tester.pump();

    expect(find.text('Sedang mengirim laporan...'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 900));
    await tester.pump();
    expect(find.text('Laporan berhasil dikirim dan tercatat.'), findsOneWidget);

    await tester.tap(find.text('Riwayat'));
    await tester.pumpAndSettle();
    expect(find.text('Pencurian sepeda'), findsOneWidget);
    expect(find.textContaining('Ilir Barat I, Palembang'), findsOneWidget);

    await tester.tap(find.text('Beranda'));
    await tester.pumpAndSettle();
    expect(find.text('Pencurian sepeda'), findsOneWidget);
  });
}
