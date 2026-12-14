import 'dart:async';

import 'package:flutter/material.dart';
import 'package:watchie/const.dart';
import 'package:watchie/data/search_engine.dart';
import 'package:watchie/widgets/media_card.dart';
import 'package:watchie/widgets/pixels/pixel_botton.dart';
import 'package:watchie/widgets/pixels/pixel_searchbar.dart';
import 'package:watchie/widgets/recommended_movie_carouesl.dart';
import 'package:watchie/widgets/recommended_tv_corousel.dart';
import 'package:watchie/widgets/trending_movie_carousel.dart';
import 'package:watchie/widgets/trending_tv_carousel.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String searchQuery = '';
  List<Media> movieSearchResults = [];
  List<Media> tvSearchResults = [];
  Timer? searchDebounce;
  int searchRequedtId = 0;
  bool isTrendingMovie = true;
  bool isRecommendedMovie = true;
  bool isSearchMovie = true;
  bool isSearching = false;
  String? searchError;

  void onSearchChanged(String value) {
    searchDebounce?.cancel();
    setState(() {
      searchQuery = value;
      movieSearchResults = [];
      tvSearchResults = [];
      searchError = null;
      isSearching = value.trim().isNotEmpty;
    });

    if (value.trim().isEmpty) {
      return;
    }
    searchDebounce = Timer(Duration(milliseconds: 400), () {
      runSearch(value);
    });
  }

  Future<void> runSearch(String value) async {
    final requestId = ++searchRequedtId;

    try {
      final movieResults = await searchMovie(value);
      final tvResults = await searchTv(value);

      if (!mounted || requestId != searchRequedtId) return;

      setState(() {
        movieSearchResults = movieResults;
        tvSearchResults = tvResults;
        isSearching = false;
      });
    } catch (_) {
      if (!mounted || requestId != searchRequedtId) return;

      setState(() {
        searchError = 'Could not load search result';
        isSearching = false;
      });
    }
  }

  @override
  void dispose() {
    searchDebounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'VICUNA HUB',
          style: TextStyle(fontWeight: FontWeight(1000)),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.only(right: 8, left: 8, top: 8),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(),
                  Text(
                    'FOR YOU',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  Row(
                    children: [
                      PixelButtonM(
                        onPressed: () {
                          setState(() {
                            isRecommendedMovie = true;
                          });
                        },
                        color: isRecommendedMovie == true
                            ? Color.fromARGB(255, 245, 24, 24)
                            : const Color.fromARGB(255, 104, 100, 100),
                        textColor: Colors.black,
                        pixelSize: 2,
                        child: Text('Movie'),
                      ),

                      SizedBox(width: 10),
                      PixelButtonM(
                        onPressed: () {
                          setState(() {
                            isRecommendedMovie = false;
                          });
                        },
                        color: isRecommendedMovie == false
                            ? Color.fromARGB(255, 245, 24, 24)
                            : const Color.fromARGB(255, 104, 100, 100),
                        textColor: Colors.black,
                        pixelSize: 2,
                        child: Text('Series'),
                      ),
                    ],
                  ),
                  recommendedTv.isEmpty || recommendedMovie.isEmpty
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: FilledButton(
                                style: FilledButton.styleFrom(
                                  shape: ContinuousRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      10,
                                    ),
                                  ),
                                ),
                                onPressed: () {},
                                child: Text('Add Recommendations'),
                              ),
                            ),
                          ],
                        )
                      : isRecommendedMovie == true
                      ? RecommendedMovieCarouesl()
                      : RecommendedTvCorousel(),

                  SizedBox(height: 10),
                  Text(
                    'TRENDING',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  Row(
                    children: [
                      PixelButtonM(
                        onPressed: () {
                          setState(() {
                            isTrendingMovie = true;
                          });
                        },
                        color: isTrendingMovie == true
                            ? Color.fromARGB(255, 245, 24, 24)
                            : const Color.fromARGB(255, 104, 100, 100),
                        textColor: Colors.black,
                        pixelSize: 2,
                        child: Text('Movie'),
                      ),

                      SizedBox(width: 10),
                      PixelButtonM(
                        onPressed: () {
                          setState(() {
                            isTrendingMovie = false;
                          });
                        },
                        color: isTrendingMovie == false
                            ? Color.fromARGB(255, 245, 24, 24)
                            : const Color.fromARGB(255, 104, 100, 100),
                        textColor: Colors.black,
                        pixelSize: 2,
                        child: Text('Series'),
                      ),
                    ],
                  ),
                  trendingTv.isEmpty
                      ? Text('dddddddd')
                      : isTrendingMovie
                      ? MovieCarousel()
                      : TvCarousel(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
