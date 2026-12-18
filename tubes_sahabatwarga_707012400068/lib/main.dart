import 'package:flutter/material.dart';

import 'helpers/hive_helper.dart';
import 'helpers/pengaturan_helper.dart';
import 'pages/halaman_laporan.dart';
import 'pages/halaman_pengaturan.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveHelper.instance.init();
  final temaGelap = await PengaturanHelper.instance.muatTemaGelap();
  runApp(SahabatWargaApp(temaGelapAwal: temaGelap));
}

class SahabatWargaApp extends StatefulWidget {
  const SahabatWargaApp({super.key, required this.temaGelapAwal});

  final bool temaGelapAwal;

  @override
  State<SahabatWargaApp> createState() => _SahabatWargaAppState();
}

class _SahabatWargaAppState extends State<SahabatWargaApp> {
  late bool _temaGelap = widget.temaGelapAwal;

  Future<void> _ubahTema(bool aktif) async {
    await PengaturanHelper.instance.simpanTemaGelap(aktif);
    if (mounted) {
      setState(() => _temaGelap = aktif);
    }
  }

  @override
  Widget build(BuildContext context) {
    const warnaUtama = Color(0xFF176B5B);
    return MaterialApp(
      title: 'Sahabat Warga',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: warnaUtama),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: warnaUtama,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: _temaGelap ? ThemeMode.dark : ThemeMode.light,
      home: BerandaSahabatWarga(
        temaGelap: _temaGelap,
        onTemaBerubah: _ubahTema,
      ),
    );
  }
}

class BerandaSahabatWarga extends StatefulWidget {
  const BerandaSahabatWarga({
    super.key,
    required this.temaGelap,
    required this.onTemaBerubah,
  });

  final bool temaGelap;
  final ValueChanged<bool> onTemaBerubah;

  @override
  State<BerandaSahabatWarga> createState() => _BerandaSahabatWargaState();
}

class _BerandaSahabatWargaState extends State<BerandaSahabatWarga> {
  int _indeksHalaman = 0;

  @override
  Widget build(BuildContext context) {
    final halaman = [
      const HalamanLaporan(),
      HalamanPengaturan(
        temaGelap: widget.temaGelap,
        onTemaBerubah: widget.onTemaBerubah,
      ),
    ];

    return Scaffold(
      body: halaman[_indeksHalaman],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indeksHalaman,
        onDestinationSelected: (indeks) {
          setState(() => _indeksHalaman = indeks);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.forum_outlined),
            selectedIcon: Icon(Icons.forum),
            label: 'Laporan',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Pengaturan',
          ),
        ],
      ),
    );
  }
}
