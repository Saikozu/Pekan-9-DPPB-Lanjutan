import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tubes_sahabatwarga_707012400068/helpers/pengaturan_helper.dart';
import 'package:tubes_sahabatwarga_707012400068/models/laporan_warga.dart';

void main() {
  late Directory temporaryDirectory;

  setUp(() async {
    temporaryDirectory = await Directory.systemTemp.createTemp(
      'sahabat-warga-test-',
    );
    Hive.init(temporaryDirectory.path);
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(LaporanWargaAdapter());
    }
    SharedPreferences.setMockInitialValues({});
  });

  tearDown(() async {
    await Hive.close();
    await temporaryDirectory.delete(recursive: true);
  });

  test(
    'Hive data remains available after closing and reopening the box',
    () async {
      final laporanBox = await Hive.openBox<LaporanWarga>('laporanWargaBox');
      await laporanBox.put(
        'laporan-1',
        LaporanWarga(
          id: 'laporan-1',
          judul: 'Lampu jalan mati',
          deskripsi: 'Lampu di dekat balai warga tidak menyala.',
          kategori: 'Fasilitas umum',
          dibuatPada: DateTime(2026, 12, 18),
        ),
      );
      await laporanBox.close();

      final boxDibukaKembali = await Hive.openBox<LaporanWarga>(
        'laporanWargaBox',
      );
      final laporan = boxDibukaKembali.get('laporan-1');

      expect(laporan, isNotNull);
      expect(laporan!.judul, 'Lampu jalan mati');
      expect(laporan.kategori, 'Fasilitas umum');

      laporan.judul = 'Lampu jalan sudah diperbaiki';
      await laporan.save();
      expect(
        boxDibukaKembali.get('laporan-1')!.judul,
        'Lampu jalan sudah diperbaiki',
      );

      await laporan.delete();
      expect(boxDibukaKembali.get('laporan-1'), isNull);
    },
  );

  test('theme preference defaults to light and persists updates', () async {
    final pengaturan = PengaturanHelper.instance;

    expect(await pengaturan.muatTemaGelap(), isFalse);

    await pengaturan.simpanTemaGelap(true);

    expect(await pengaturan.muatTemaGelap(), isTrue);
  });
}
