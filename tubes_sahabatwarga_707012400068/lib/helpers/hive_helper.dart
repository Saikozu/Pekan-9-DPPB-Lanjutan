import 'package:hive_flutter/hive_flutter.dart';

import '../models/laporan_warga.dart';

class HiveHelper {
  HiveHelper._();

  static final HiveHelper instance = HiveHelper._();
  static const String namaBoxLaporan = 'laporanWargaBox';

  late Box<LaporanWarga> _box;

  Box<LaporanWarga> get box => _box;

  Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(LaporanWargaAdapter());
    }
    _box = await Hive.openBox<LaporanWarga>(namaBoxLaporan);
  }
}
