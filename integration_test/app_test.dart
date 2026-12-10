import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter/material.dart';
import 'package:nusa_kas/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('menambah dua transaksi dan memeriksa saldo akhir', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('tambahButton')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('keteranganField')), 'Iuran anggota');
    await tester.enterText(find.byKey(const Key('nominalField')), '500000');
    await tester.tap(find.byKey(const Key('simpanButton')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('tambahButton')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('keteranganField')), 'Beli perlengkapan');
    await tester.enterText(find.byKey(const Key('nominalField')), '125000');
    await tester.tap(find.byKey(const Key('jenisField')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pengeluaran').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('simpanButton')));
    await tester.pumpAndSettle();

    expect(find.text('Rp 375.000'), findsOneWidget);
    expect(find.text('Iuran anggota'), findsOneWidget);
    expect(find.text('Beli perlengkapan'), findsOneWidget);
  });
}
