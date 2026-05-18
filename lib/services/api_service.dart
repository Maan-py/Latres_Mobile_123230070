import "dart:convert";

import "package:http/http.dart" as http;
import "package:tugas_film/models/tv_show.dart";

class ApiService {
  static const String baseUrl = "https://api.tvmaze.com/shows";

  static Future<List<TvShow>> getTvShows() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final tvShows = jsonDecode(response.body);
      return tvShows.map<TvShow>((e) => TvShow.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load TV shows");
    }
  }

  static Future<TvShow> getTvShowDetail(int id) async {
    final response = await http.get(Uri.parse("$baseUrl/$id"));

    if(response.statusCode == 200) {
      final tvShow = jsonDecode(response.body);

      return TvShow.fromJson(tvShow);
    } else {
      throw Exception("Failed to load TV show detail");
    }
  }
}
