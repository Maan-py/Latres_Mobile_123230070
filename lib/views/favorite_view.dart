import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tugas_film/controllers/favorite_controller.dart';
import 'package:tugas_film/models/tv_show.dart';

class FavoriteView extends StatelessWidget {
  FavoriteView({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure FavoriteController is registered
    if (!Get.isRegistered<FavoriteController>()) {
      Get.put(FavoriteController());
    }
    final FavoriteController favoriteController =
        Get.find<FavoriteController>();

    return Scaffold(
      appBar: AppBar(title: Text("Daftar Favorit")),
      body: Obx(() {
        if (favoriteController.favoriteList.isEmpty) {
          return const Center(
            child: Text(
              "Belum ada film favorit yang disimpan.",
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: favoriteController.favoriteList.length,
          itemBuilder: (context, index) {
            final tvShow = favoriteController.favoriteList[index];

            return Card(
              color: Colors.grey[900],
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(8),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: tvShow.imageMedium != null
                      ? Image.network(
                          tvShow.imageMedium!,
                          width: 50,
                          height: 70,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          width: 50,
                          height: 70,
                          color: Colors.grey[800],
                          child: const Icon(
                            Icons.broken_image,
                            color: Colors.grey,
                          ),
                        ),
                ),
                title: Text(
                  tvShow.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6.0),
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        "${tvShow.rating}",
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  Get.toNamed('/detail', arguments: {'id': tvShow.id});
                },
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  onPressed: () {
                    favoriteController.toggleFavorite(
                      TvShow(
                        id: tvShow.id,
                        name: tvShow.name,
                        rating: tvShow.rating,
                        imageMedium: tvShow.imageMedium,
                        imageOriginal: tvShow.imageOriginal,
                        genres: tvShow.genres,
                        summary: tvShow.summary,
                      ),
                    );
                  },
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
