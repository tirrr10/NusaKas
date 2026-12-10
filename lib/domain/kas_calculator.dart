import 'models/transaksi.dart';

class KasCalculator {
  double totalPemasukan(List<Transaksi> transaksi) => transaksi
      .where((item) => item.jenis == JenisTransaksi.pemasukan)
      .fold(0.0, (total, item) => total + item.nominal);

  double totalPengeluaran(List<Transaksi> transaksi) => transaksi
      .where((item) => item.jenis == JenisTransaksi.pengeluaran)
      .fold(0.0, (total, item) => total + item.nominal);

  double hitungSaldo(List<Transaksi> transaksi) =>
      totalPemasukan(transaksi) - totalPengeluaran(transaksi);
}
