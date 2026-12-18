import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../helpers/hive_helper.dart';
import '../models/laporan_warga.dart';

class HalamanLaporan extends StatelessWidget {
  const HalamanLaporan({super.key});

  static const List<String> _kategori = [
    'Kebersihan',
    'Keamanan',
    'Fasilitas umum',
    'Lainnya',
  ];

  Future<void> _tampilkanForm(
    BuildContext context, [
    LaporanWarga? laporanLama,
  ]) async {
    final formKey = GlobalKey<FormState>();
    final judulController = TextEditingController(
      text: laporanLama?.judul ?? '',
    );
    final deskripsiController = TextEditingController(
      text: laporanLama?.deskripsi ?? '',
    );
    var kategoriTerpilih = laporanLama?.kategori ?? _kategori.first;

    try {
      final disimpan = await showDialog<bool>(
        context: context,
        builder: (context) => StatefulBuilder(
          builder: (context, setStateDialog) => AlertDialog(
            title: Text(laporanLama == null ? 'Buat laporan' : 'Edit laporan'),
            content: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: judulController,
                      autofocus: true,
                      decoration: const InputDecoration(
                        labelText: 'Judul',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Judul wajib diisi';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: kategoriTerpilih,
                      decoration: const InputDecoration(
                        labelText: 'Kategori',
                        border: OutlineInputBorder(),
                      ),
                      items: _kategori
                          .map(
                            (kategori) => DropdownMenuItem(
                              value: kategori,
                              child: Text(kategori),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setStateDialog(() => kategoriTerpilih = value);
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: deskripsiController,
                      minLines: 3,
                      maxLines: 5,
                      decoration: const InputDecoration(
                        labelText: 'Deskripsi',
                        alignLabelWithHint: true,
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Deskripsi wajib diisi';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Batal'),
              ),
              FilledButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    Navigator.pop(context, true);
                  }
                },
                child: const Text('Simpan'),
              ),
            ],
          ),
        ),
      );

      if (disimpan != true) return;

      if (laporanLama == null) {
        final id = DateTime.now().microsecondsSinceEpoch.toString();
        await HiveHelper.instance.box.put(
          id,
          LaporanWarga(
            id: id,
            judul: judulController.text.trim(),
            deskripsi: deskripsiController.text.trim(),
            kategori: kategoriTerpilih,
            dibuatPada: DateTime.now(),
          ),
        );
      } else {
        laporanLama
          ..judul = judulController.text.trim()
          ..deskripsi = deskripsiController.text.trim()
          ..kategori = kategoriTerpilih;
        await laporanLama.save();
      }
    } finally {
      judulController.dispose();
      deskripsiController.dispose();
    }
  }

  Future<bool> _konfirmasiHapus(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Hapus laporan?'),
            content: const Text('Laporan ini akan dihapus dari perangkat.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Batal'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Hapus'),
              ),
            ],
          ),
        ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    final box = HiveHelper.instance.box;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan Warga'),
        actions: [
          IconButton(
            tooltip: 'Tentang penyimpanan',
            onPressed: () {
              showAboutDialog(
                context: context,
                applicationName: 'Sahabat Warga',
                children: const [
                  Text(
                    'Laporan disimpan secara lokal dengan Hive dan tetap '
                    'tersedia setelah aplikasi dibuka kembali.',
                  ),
                ],
              );
            },
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: ValueListenableBuilder<Box<LaporanWarga>>(
        valueListenable: box.listenable(),
        builder: (context, laporanBox, _) {
          final daftarLaporan = laporanBox.values.toList()
            ..sort((a, b) => b.dibuatPada.compareTo(a.dibuatPada));

          if (daftarLaporan.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.forum_outlined, size: 56),
                    SizedBox(height: 12),
                    Text('Belum ada laporan', style: TextStyle(fontSize: 18)),
                    SizedBox(height: 4),
                    Text('Tekan tombol + untuk membuat laporan warga.'),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: daftarLaporan.length,
            itemBuilder: (context, index) {
              final laporan = daftarLaporan[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.campaign_outlined),
                  ),
                  title: Text(laporan.judul),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      '${laporan.kategori} • ${_formatTanggal(laporan.dibuatPada)}'
                      '\n${laporan.deskripsi}',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  isThreeLine: true,
                  trailing: PopupMenuButton<String>(
                    tooltip: 'Aksi laporan',
                    onSelected: (aksi) async {
                      if (aksi == 'edit') {
                        await _tampilkanForm(context, laporan);
                      } else if (aksi == 'hapus' &&
                          await _konfirmasiHapus(context)) {
                        await laporan.delete();
                      }
                    },
                    itemBuilder: (context) => const [
                      PopupMenuItem(
                        value: 'edit',
                        child: ListTile(
                          leading: Icon(Icons.edit_outlined),
                          title: Text('Edit'),
                        ),
                      ),
                      PopupMenuItem(
                        value: 'hapus',
                        child: ListTile(
                          leading: Icon(Icons.delete_outline),
                          title: Text('Hapus'),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _tampilkanForm(context),
        icon: const Icon(Icons.add),
        label: const Text('Buat laporan'),
      ),
    );
  }

  static String _formatTanggal(DateTime tanggal) {
    final lokal = tanggal.toLocal();
    final hari = lokal.day.toString().padLeft(2, '0');
    final bulan = lokal.month.toString().padLeft(2, '0');
    final jam = lokal.hour.toString().padLeft(2, '0');
    final menit = lokal.minute.toString().padLeft(2, '0');
    return '$hari/$bulan/${lokal.year} $jam:$menit';
  }
}
