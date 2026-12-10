import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kas/domain/kas_calculator.dart';
import 'package:nusa_kas/domain/models/transaksi.dart';
import 'package:nusa_kas/ui/kas/kas_view_model.dart';

void main() {
  final calculator = KasCalculator();
  Transaksi tx(double nominal, JenisTransaksi jenis, [String id = '1']) => Transaksi(
    id: id, keterangan: 'Tes', nominal: nominal, jenis: jenis, tanggal: DateTime(2026, 1, 1));

  test('daftar kosong menghasilkan saldo nol', () => expect(calculator.hitungSaldo([]), 0));
  test('daftar kosong menghasilkan pemasukan nol', () => expect(calculator.totalPemasukan([]), 0));
  test('daftar kosong menghasilkan pengeluaran nol', () => expect(calculator.totalPengeluaran([]), 0));
  test('menghitung satu pemasukan', () => expect(calculator.totalPemasukan([tx(100, JenisTransaksi.pemasukan)]), 100));
  test('menghitung satu pengeluaran', () => expect(calculator.totalPengeluaran([tx(40, JenisTransaksi.pengeluaran)]), 40));
  test('saldo adalah pemasukan dikurangi pengeluaran', () => expect(calculator.hitungSaldo([
    tx(500, JenisTransaksi.pemasukan), tx(125, JenisTransaksi.pengeluaran, '2')]), 375));
  test('beberapa transaksi dijumlahkan berdasarkan jenis', () => expect(calculator.totalPemasukan([
    tx(100, JenisTransaksi.pemasukan), tx(250, JenisTransaksi.pemasukan, '2'),
    tx(30, JenisTransaksi.pengeluaran, '3')]), 350));
  test('pengeluaran tepat sama dengan saldo menghasilkan nol', () => expect(calculator.hitungSaldo([
    tx(200, JenisTransaksi.pemasukan), tx(200, JenisTransaksi.pengeluaran, '2')]), 0));

  test('view model menolak nominal nol dan negatif', () {
    final vm = KasViewModel();
    expect(vm.tambahTransaksi(keterangan: 'Tes', nominal: 0, jenis: JenisTransaksi.pemasukan), isNotNull);
    expect(vm.tambahTransaksi(keterangan: 'Tes', nominal: -10, jenis: JenisTransaksi.pemasukan), isNotNull);
  });

  test('view model menolak pengeluaran melebihi saldo', () {
    final vm = KasViewModel();
    vm.tambahTransaksi(keterangan: 'Modal', nominal: 100, jenis: JenisTransaksi.pemasukan);
    expect(vm.tambahTransaksi(keterangan: 'Belanja', nominal: 101, jenis: JenisTransaksi.pengeluaran), isNotNull);
    expect(vm.saldo, 100);
  });

  test('view model menerima pengeluaran tepat sama dengan saldo', () {
    final vm = KasViewModel();
    vm.tambahTransaksi(keterangan: 'Modal', nominal: 100, jenis: JenisTransaksi.pemasukan);
    expect(vm.tambahTransaksi(keterangan: 'Belanja', nominal: 100, jenis: JenisTransaksi.pengeluaran), isNull);
    expect(vm.saldo, 0);
  });
}
