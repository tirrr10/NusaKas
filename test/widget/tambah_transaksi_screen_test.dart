import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kas/ui/kas/kas_view_model.dart';
import 'package:nusa_kas/ui/kas/tambah_transaksi_screen.dart';

void main() {
  testWidgets('menampilkan seluruh kolom dan tombol simpan', (tester) async {
    await tester.pumpWidget(MaterialApp(home: TambahTransaksiScreen(viewModel: KasViewModel())));
    expect(find.byKey(const Key('keteranganField')), findsOneWidget);
    expect(find.byKey(const Key('nominalField')), findsOneWidget);
    expect(find.byKey(const Key('jenisField')), findsOneWidget);
    expect(find.byKey(const Key('simpanButton')), findsOneWidget);
  });

  testWidgets('validasi keterangan dan nominal kosong', (tester) async {
    await tester.pumpWidget(MaterialApp(home: TambahTransaksiScreen(viewModel: KasViewModel())));
    await tester.tap(find.byKey(const Key('simpanButton')));
    await tester.pump();
    expect(find.text('Keterangan wajib diisi'), findsOneWidget);
    expect(find.text('Nominal harus berupa angka'), findsOneWidget);
  });
}
