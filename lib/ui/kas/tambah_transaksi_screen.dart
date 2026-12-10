import 'package:flutter/material.dart';
import '../../domain/models/transaksi.dart';
import 'kas_view_model.dart';

class TambahTransaksiScreen extends StatefulWidget {
  final KasViewModel viewModel;
  const TambahTransaksiScreen({super.key, required this.viewModel});

  @override
  State<TambahTransaksiScreen> createState() => _TambahTransaksiScreenState();
}

class _TambahTransaksiScreenState extends State<TambahTransaksiScreen> {
  final _formKey = GlobalKey<FormState>();
  final _keteranganController = TextEditingController();
  final _nominalController = TextEditingController();
  JenisTransaksi _jenis = JenisTransaksi.pemasukan;

  @override
  void dispose() {
    _keteranganController.dispose();
    _nominalController.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;
    final error = widget.viewModel.tambahTransaksi(
      keterangan: _keteranganController.text,
      nominal: double.parse(_nominalController.text),
      jenis: _jenis,
    );
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Tambah Transaksi')),
    body: Form(
      key: _formKey,
      child: ListView(padding: const EdgeInsets.all(20), children: [
        TextFormField(
          key: const Key('keteranganField'), controller: _keteranganController,
          decoration: const InputDecoration(labelText: 'Keterangan', border: OutlineInputBorder()),
          validator: (value) => value == null || value.trim().isEmpty ? 'Keterangan wajib diisi' : null,
        ),
        const SizedBox(height: 16),
        TextFormField(
          key: const Key('nominalField'), controller: _nominalController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'Nominal (Rp)', border: OutlineInputBorder()),
          validator: (value) {
            final nominal = double.tryParse(value ?? '');
            if (nominal == null) return 'Nominal harus berupa angka';
            if (nominal <= 0) return 'Nominal harus lebih dari nol';
            return null;
          },
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<JenisTransaksi>(
          key: const Key('jenisField'), value: _jenis,
          decoration: const InputDecoration(labelText: 'Jenis Transaksi', border: OutlineInputBorder()),
          items: const [
            DropdownMenuItem(value: JenisTransaksi.pemasukan, child: Text('Pemasukan')),
            DropdownMenuItem(value: JenisTransaksi.pengeluaran, child: Text('Pengeluaran')),
          ],
          onChanged: (value) => setState(() => _jenis = value ?? JenisTransaksi.pemasukan),
        ),
        const SizedBox(height: 24),
        FilledButton(key: const Key('simpanButton'), onPressed: _simpan, child: const Text('Simpan')),
      ]),
    ),
  );
}
