class TvShow {
  final int id;
  final String name;
  final double rating;
  final List<String> genres;
  final String summary;
  final String? imageMedium;
  final String? imageOriginal;

  TvShow({
    required this.id,
    required this.name,
    required this.rating,
    required this.genres,
    required this.summary,
    this.imageMedium,
    this.imageOriginal,
  });

  factory TvShow.fromJson(Map<String, dynamic> json) {
    return TvShow(
      id: json["id"] ?? 0,
      name: json["name"] ?? "",
      rating:
          json["rating"]["average"] != null && json["rating"]["average"] != null
          ? (json["rating"]["average"] as num).toDouble()
          : 0.0,
      genres: json["genres"] != null ? List<String>.from(json["genres"]) : [],
      summary: json["summary"] ?? "",
      imageMedium: json["image"] != null ? json["image"]["medium"] : null,
      imageOriginal: json["image"] != null ? json["image"]["original"] : null,
    );
  }
}
