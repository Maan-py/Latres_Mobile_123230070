import 'package:hive/hive.dart';

// 1. Sesuaikan nama part sesuai dengan nama file barumu
part 'favorite_tv_show.g.dart';

@HiveType(typeId: 0)
class FavoriteTvShow {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final double rating;

  @HiveField(3)
  final List<String> genres;

  @HiveField(4)
  final String summary;

  @HiveField(5)
  final String? imageMedium;

  @HiveField(6)
  final String? imageOriginal;

  @HiveField(7)
  final String owner;

  FavoriteTvShow({
    required this.id,
    required this.name,
    required this.rating,
    required this.genres,
    required this.summary,
    this.imageMedium,
    this.imageOriginal,
    required this.owner,
  });
}
