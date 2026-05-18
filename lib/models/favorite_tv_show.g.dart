// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_tv_show.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FavoriteTvShowAdapter extends TypeAdapter<FavoriteTvShow> {
  @override
  final int typeId = 0;

  @override
  FavoriteTvShow read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FavoriteTvShow(
      id: fields[0] as int,
      name: fields[1] as String,
      rating: fields[2] as double,
      genres: (fields[3] as List).cast<String>(),
      summary: fields[4] as String,
      imageMedium: fields[5] as String?,
      imageOriginal: fields[6] as String?,
      owner: fields[7] as String,
    );
  }

  @override
  void write(BinaryWriter writer, FavoriteTvShow obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.rating)
      ..writeByte(3)
      ..write(obj.genres)
      ..writeByte(4)
      ..write(obj.summary)
      ..writeByte(5)
      ..write(obj.imageMedium)
      ..writeByte(6)
      ..write(obj.imageOriginal)
      ..writeByte(7)
      ..write(obj.owner);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FavoriteTvShowAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
