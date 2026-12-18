import 'package:flutter/material.dart';

class HalamanPengaturan extends StatelessWidget {
  const HalamanPengaturan({
    super.key,
    required this.temaGelap,
    required this.onTemaBerubah,
  });

  final bool temaGelap;
  final ValueChanged<bool> onTemaBerubah;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: SwitchListTile(
              secondary: Icon(temaGelap ? Icons.dark_mode : Icons.light_mode),
              title: const Text('Tema gelap'),
              subtitle: const Text('Preferensi ini disimpan di perangkat.'),
              value: temaGelap,
              onChanged: onTemaBerubah,
            ),
          ),
          const SizedBox(height: 16),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Penyimpanan lokal',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Data laporan tersimpan sebagai objek pada Hive Box '
                    'laporanWargaBox. Preferensi tema disimpan sebagai nilai '
                    'boolean di SharedPreferences.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
