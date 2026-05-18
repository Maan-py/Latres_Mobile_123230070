import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tugas_film/controllers/detail_controller.dart';
import 'package:tugas_film/controllers/favorite_controller.dart';

class DetailView extends StatelessWidget {
  final DetailController detailController = Get.put(DetailController());
  final FavoriteController favoriteController = Get.find<FavoriteController>();
  DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final int showId = Get.arguments['id'] as int;
    detailController.fetchDetailShow(showId);
    return Scaffold(
      appBar: AppBar(title: Text("Detail")),
      body: Obx(() {
        if (detailController.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.red),
          );
        }

        final detailShow = detailController.tvShowDetail.value;

        if (detailShow == null) {
          return const Center(
            child: Text(
              "Data detail tidak ditemukan",
              style: TextStyle(color: Colors.white),
            ),
          );
        }

        return SingleChildScrollView(
          // padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar
              Center(
                child: ClipRRect(
                  child: detailShow.imageOriginal != null
                      ? Image.network(
                          detailShow.imageOriginal!,
                          height: 400,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        )
                      : Container(
                          height: 400,
                          color: Colors.grey[800],
                          child: Center(
                            child: Icon(
                              Icons.broken_image,
                              color: Colors.grey,
                              size: 48,
                            ),
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 24),

              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Judul
                        Expanded(
                          child: Text(
                            detailShow.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Rating
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 20),
                        const SizedBox(width: 6),
                        Text(
                          "${detailShow.rating}",
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Genre
                    Wrap(
                      spacing: 8,
                      children: [
                        Text(
                          detailShow.genres.join(", "),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.play_arrow,
                              color: Colors.white,
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                              minimumSize: const Size(double.infinity, 45),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            label: Text(
                              "Nonton",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                        SizedBox(width: 15),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[900],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Obx(() {
                            bool isFav = favoriteController.favoriteList.any(
                              (element) => element.id == detailShow.id,
                            );
                            return IconButton(
                              icon: Icon(
                                isFav ? Icons.favorite : Icons.favorite_border,
                                color: isFav ? Colors.red : Colors.white,
                              ),
                              onPressed: () {
                                favoriteController.toggleFavorite(detailShow);
                              },
                            );
                          }),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Overview",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),
                    Text(
                      detailShow.summary.replaceAll(RegExp(r'<[^>]*>'), ''),
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
