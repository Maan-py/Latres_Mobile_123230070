import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tugas_film/models/favorite_tv_show.dart';
import 'package:tugas_film/models/tv_show.dart';

class FavoriteController extends GetxController {
  final Box<FavoriteTvShow> favoriteBox = Hive.box<FavoriteTvShow>(
    'favorite_tv_shows',
  );
  RxList<FavoriteTvShow> favoriteList = <FavoriteTvShow>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  void loadFavorites() {
    favoriteList.value = favoriteBox.values.toList();
  }

  void toggleFavorite(TvShow show) {
    if (isFavorite(show.id)) {
      favoriteBox.delete(show.id);
      Get.snackbar(
        "Favorit",
        "${show.name} dihapus dari favorit",
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      final favShow = FavoriteTvShow(
        id: show.id,
        name: show.name,
        rating: show.rating,
        genres: show.genres,
        summary: show.summary,
        imageMedium: show.imageMedium,
        imageOriginal: show.imageOriginal,
      );

      favoriteBox.put(show.id, favShow);
      Get.snackbar(
        "Favorit",
        "${show.name} disimpan ke favorit",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
    loadFavorites();
  }

  bool isFavorite(int id) {
    return favoriteBox.containsKey(id);
  }
}
