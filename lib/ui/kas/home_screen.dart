import 'package:flutter/material.dart';
import '../../domain/models/transaksi.dart';
import 'kas_view_model.dart';
import 'tambah_transaksi_screen.dart';

class HomeScreen extends StatelessWidget {
  final KasViewModel viewModel;
  const HomeScreen({super.key, required this.viewModel});

  String rupiah(double value) =>
      'Rp ${value.toStringAsFixed(0).replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.')}';

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: viewModel,
      builder: (context, _) => Scaffold(
        appBar: AppBar(title: const Text('NusaKas'), centerTitle: true),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Saldo Kas Saat Ini'),
                  const SizedBox(height: 8),
                  Text(rupiah(viewModel.saldo), key: const Key('saldoText'),
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                ]),
              ),
            ),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: _Ringkasan(judul: 'Pemasukan', nilai: rupiah(viewModel.pemasukan), warna: Colors.green)),
              const SizedBox(width: 10),
              Expanded(child: _Ringkasan(judul: 'Pengeluaran', nilai: rupiah(viewModel.pengeluaran), warna: Colors.red)),
            ]),
            const SizedBox(height: 22),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Riwayat Transaksi', style: Theme.of(context).textTheme.titleLarge),
              FilledButton.icon(
                key: const Key('tambahButton'),
                onPressed: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => TambahTransaksiScreen(viewModel: viewModel))),
                icon: const Icon(Icons.add), label: const Text('Tambah'),
              ),
            ]),
            const SizedBox(height: 8),
            if (viewModel.transaksi.isEmpty)
              const Padding(padding: EdgeInsets.all(28), child: Center(child: Text('Belum ada transaksi.')))
            else
              ...viewModel.transaksi.map((item) => Dismissible(
                key: ValueKey(item.id), direction: DismissDirection.endToStart,
                background: Container(alignment: Alignment.centerRight, padding: const EdgeInsets.only(right: 20),
                  color: Colors.red, child: const Icon(Icons.delete, color: Colors.white)),
                onDismissed: (_) => viewModel.hapusTransaksi(item.id),
                child: ListTile(
                  leading: CircleAvatar(child: Icon(item.jenis == JenisTransaksi.pemasukan ? Icons.south_west : Icons.north_east)),
                  title: Text(item.keterangan),
                  subtitle: Text('${item.tanggal.day}/${item.tanggal.month}/${item.tanggal.year}'),
                  trailing: Text('${item.jenis == JenisTransaksi.pemasukan ? '+' : '-'} ${rupiah(item.nominal)}',
                    style: TextStyle(color: item.jenis == JenisTransaksi.pemasukan ? Colors.green : Colors.red, fontWeight: FontWeight.bold)),
                ),
              )),
          ],
        ),
      ),
    );
  }
}

class _Ringkasan extends StatelessWidget {
  final String judul;
  final String nilai;
  final Color warna;
  const _Ringkasan({required this.judul, required this.nilai, required this.warna});
  @override
  Widget build(BuildContext context) => Card(child: Padding(
    padding: const EdgeInsets.all(14),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(judul), const SizedBox(height: 6),
      Text(nilai, style: TextStyle(color: warna, fontWeight: FontWeight.bold)),
    ]),
  ));
}
