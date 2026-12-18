// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'laporan_warga.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LaporanWargaAdapter extends TypeAdapter<LaporanWarga> {
  @override
  final int typeId = 0;

  @override
  LaporanWarga read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LaporanWarga(
      id: fields[0] as String,
      judul: fields[1] as String,
      deskripsi: fields[2] as String,
      kategori: fields[3] as String,
      dibuatPada: fields[4] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, LaporanWarga obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.judul)
      ..writeByte(2)
      ..write(obj.deskripsi)
      ..writeByte(3)
      ..write(obj.kategori)
      ..writeByte(4)
      ..write(obj.dibuatPada);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LaporanWargaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
