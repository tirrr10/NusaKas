# NusaKas

Aplikasi Flutter sederhana untuk mencatat pemasukan dan pengeluaran kas himpunan.

## Fitur
- Ringkasan saldo, total pemasukan, dan total pengeluaran.
- Menambah transaksi dengan validasi keterangan dan nominal.
- Menolak nominal nol/negatif dan pengeluaran yang melebihi saldo.
- Menghapus transaksi dengan menggeser item (Dismissible).
- Unit test, widget test, dan integration test.

## Struktur
```text
lib/
├── main.dart
├── domain/
│   ├── kas_calculator.dart
│   └── models/transaksi.dart
├── data/repositories/transaksi_repository.dart
└── ui/kas/
    ├── kas_view_model.dart
    ├── home_screen.dart
    └── tambah_transaksi_screen.dart
test/unit/kas_calculator_test.dart
test/widget/tambah_transaksi_screen_test.dart
integration_test/app_test.dart
```

## Menjalankan aplikasi
Setelah mengekstrak project, jalankan `flutter create .` satu kali untuk membuat folder platform Android/iOS yang diperlukan, kemudian:
```bash
flutter pub get
flutter run
```

## Menjalankan pengujian
```bash
flutter test
flutter test integration_test/app_test.dart -d <ID_DEVICE>
```
Jalankan integration test pada emulator/HP yang aktif. Ganti `<ID_DEVICE>` dengan ID dari `flutter devices`.

## Screenshot
Simpan screenshot aplikasi pada folder `screenshots/`, lalu tampilkan di bawah ini:

### Home Screen
![Home Screen](screenshots/home_screen.png)

### Tambah Transaksi Screen
![Tambah Transaksi Screen](screenshots/tambah_transaksi_screen.png)

### Hasil Unit Test
![Hasil Unit Test](screenshots/unit_test.png)

### Hasil Integration Test
![Hasil Integration Test](screenshots/integration_test.png)

> Gambar di atas adalah lokasi/placeholder. Ganti dengan screenshot asli setelah aplikasi dan pengujian dijalankan.
