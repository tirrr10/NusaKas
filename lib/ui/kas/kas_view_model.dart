import 'package:flutter/foundation.dart';
import '../../data/repositories/transaksi_repository.dart';
import '../../domain/kas_calculator.dart';
import '../../domain/models/transaksi.dart';

class KasViewModel extends ChangeNotifier {
  final TransaksiRepository repository;
  final KasCalculator calculator;

  KasViewModel({TransaksiRepository? repository, KasCalculator? calculator})
      : repository = repository ?? TransaksiRepository(),
        calculator = calculator ?? KasCalculator();

  List<Transaksi> get transaksi => repository.semua;
  double get saldo => calculator.hitungSaldo(transaksi);
  double get pemasukan => calculator.totalPemasukan(transaksi);
  double get pengeluaran => calculator.totalPengeluaran(transaksi);

  String? tambahTransaksi({
    required String keterangan,
    required double nominal,
    required JenisTransaksi jenis,
  }) {
    if (keterangan.trim().isEmpty) return 'Keterangan wajib diisi.';
    if (nominal <= 0) return 'Nominal harus lebih dari nol.';
    if (jenis == JenisTransaksi.pengeluaran && nominal > saldo) {
      return 'Pengeluaran melebihi saldo yang tersedia.';
    }
    repository.tambah(Transaksi(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      keterangan: keterangan.trim(),
      nominal: nominal,
      jenis: jenis,
      tanggal: DateTime.now(),
    ));
    notifyListeners();
    return null;
  }

  void hapusTransaksi(String id) {
    repository.hapus(id);
    notifyListeners();
  }
}
