# Sahabat Warga

Aplikasi Flutter sederhana untuk mencatat laporan warga secara lokal.

## Penyimpanan lokal

- Hive menyimpan laporan terstruktur pada `laporanWargaBox`. Setiap laporan berisi
  `id`, `judul`, `deskripsi`, `kategori`, dan `dibuatPada`. ID laporan digunakan
  sebagai key agar setiap laporan dapat dibaca, diperbarui, atau dihapus sendiri.
- SharedPreferences menyimpan preferensi tema gelap sebagai nilai boolean.
- Hive diinisialisasi sebelum `runApp()`, dan adapter `LaporanWarga` dibuat dari
  anotasi model menggunakan `build_runner`.

## Menjalankan aplikasi

```shell
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

Jalankan pengujian penyimpanan dengan:

```shell
flutter test
```
