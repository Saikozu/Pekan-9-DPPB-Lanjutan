import 'package:hive/hive.dart';

part 'laporan_warga.g.dart';

@HiveType(typeId: 0)
class LaporanWarga extends HiveObject {
  LaporanWarga({
    required this.id,
    required this.judul,
    required this.deskripsi,
    required this.kategori,
    required this.dibuatPada,
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  String judul;

  @HiveField(2)
  String deskripsi;

  @HiveField(3)
  String kategori;

  @HiveField(4)
  final DateTime dibuatPada;
}
