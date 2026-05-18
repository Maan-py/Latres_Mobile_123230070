import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tugas_film/models/favorite_tv_show.dart';
import 'package:tugas_film/models/tv_show.dart';
import 'package:tugas_film/controllers/auth_controller.dart';

class FavoriteController extends GetxController {
  final Box<FavoriteTvShow> favoriteBox = Hive.box<FavoriteTvShow>(
    'favorite_tv_shows',
  );
  RxList<FavoriteTvShow> favoriteList = <FavoriteTvShow>[].obs;
  late final AuthController authController;

  @override
  void onInit() {
    super.onInit();
    authController = Get.find();
    loadFavorites();
    ever(authController.username, (_) => loadFavorites());
  }

  void loadFavorites() {
    final user = authController.username.value;
    if (user.isEmpty) {
      favoriteList.value = <FavoriteTvShow>[];
      return;
    }

    favoriteList.value = favoriteBox.values
        .where((f) => f.owner == user)
        .toList();
  }

  void toggleFavorite(TvShow show) {
    final user = authController.username.value;
    if (user.isEmpty) {
      Get.snackbar(
        "Favorit",
        "Silakan login terlebih dahulu",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final key = '${user}_${show.id}';
    if (favoriteBox.containsKey(key)) {
      favoriteBox.delete(key);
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
        owner: user,
      );

      favoriteBox.put(key, favShow);
      Get.snackbar(
        "Favorit",
        "${show.name} disimpan ke favorit",
        snackPosition: SnackPosition.BOTTOM,
      );
    }

    loadFavorites();
  }

  bool isFavorite(int id) {
    final user = authController.username.value;
    if (user.isEmpty) return false;
    return favoriteBox.containsKey('${user}_$id');
  }
}
