import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:watchie/const.dart';
import 'package:watchie/data/recommendation_engine.dart';
import 'package:watchie/data/trending_engine.dart';
import 'package:watchie/tmbd_services.dart';

Future<void> getPopularMovie() async {
  var response = await http.get(
    Uri.parse(
      'https://api.themoviedb.org/3/movie/popular'
      '?language=en-US&page=1',
    ),
    headers: {
      "Authorization": "Bearer $tmbdApiKey",
      "accept": "application/json",
    },
  );
  print('pstatusCode: ${response.statusCode}');
  Map<String, dynamic> data = jsonDecode(response.body);
  List<dynamic> results = data["results"];

  trendingMovie.clear();
  for (var result in results) {
    int id = result["id"];
    String mediaType = "movie";
    double rating = result["vote_average"];
    String title = result["title"];
    String description = result["overview"];
    String poster = "https://image.tmdb.org/t/p/w500${result["poster_path"]}";
    int year = int.tryParse((result["release_date"]).substring(0, 4)) ?? 0;

    List<dynamic> genreIds = result["genre_ids"];
    List<String> genres = genreIds.map((id) {
      return genreMapId[id]!;
    }).toList();
    Media movie = Media(
      id,
      mediaType,
      title,
      poster,
      genres,
      year,
      rating,
      description,
    );

    popularMovie.add(movie);
  }
}

Future<void> getPopularTv() async {
  var response = await http.get(
    Uri.parse(
      'https://api.themoviedb.org/3/tv/popular'
      '?language=en-US&page=1',
    ),
    headers: {
      "Authorization": "Bearer $tmbdApiKey",
      "accept": "application/json",
    },
  );
  print('ppstatusCode: ${response.statusCode}');
  Map<String, dynamic> data = jsonDecode(response.body);
  List<dynamic> results = data["results"];

  trendingTv.clear();
  for (var result in results) {
    int id = result["id"];
    String mediaType = "tv";
    double rating = result["vote_average"];
    String title = result["name"];
    String description = result["overview"];
    String poster = "https://image.tmdb.org/t/p/w500${result["poster_path"]}";
    int year = int.tryParse((result["first_air_date"]).substring(0, 4)) ?? 0;

    List<dynamic> genreIds = result["genre_ids"];
    List<String> genres = genreIds.map((id) {
      return tvGenreMapId[id]!;
    }).toList();
    Media tv = Media(
      id,
      mediaType,
      title,
      poster,
      genres,
      year,
      rating,
      description,
    );

    popularTv.add(tv);
  }
}
