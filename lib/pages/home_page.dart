import 'dart:async';
import 'package:flutter/material.dart';

import 'package:watchie/const.dart';
import 'package:watchie/data/search_engine.dart';
import 'package:watchie/widgets/pixels/pixel_botton.dart';
import 'package:watchie/widgets/pixels/pixel_container.dart';
import 'package:watchie/widgets/popular_movie_carousel.dart';
import 'package:watchie/widgets/popular_tv_carousel.dart';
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
  bool isMovie = true;
  String? searchError;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 244, 219),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 244, 219),
        centerTitle: true,
        title: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              'VICUNA',
              style: TextStyle(
                color: Color.fromARGB(255, 245, 24, 24),
                fontWeight: FontWeight(1000),
              ),
            ),
            PixelContainer(
              width: 100,
              color: Color.fromARGB(255, 245, 24, 24),
              padding: EdgeInsets.all(0),
              pixelSize: 2,
              child: Center(
                child: Text(
                  'HUB',
                  style: TextStyle(
                    color: const Color.fromARGB(255, 255, 244, 219),
                    fontWeight: FontWeight(1000),
                  ),
                ),
              ),
            ),
          ],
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
                  Wrap(
                    children: [
                      PixelButtonM(
                        onPressed: () {
                          setState(() {
                            isMovie = true;
                          });
                        },
                        color: isMovie == true
                            ? Color.fromARGB(255, 245, 24, 24)
                            : const Color.fromARGB(255, 255, 244, 219),

                        pixelSize: 1.5,
                        child: Text('Movie'),
                      ),

                      SizedBox(width: 10),
                      PixelButtonM(
                        onPressed: () {
                          setState(() {
                            isMovie = false;
                          });
                        },
                        color: isMovie == false
                            ? Color.fromARGB(255, 245, 24, 24)
                            : const Color.fromARGB(255, 255, 244, 219),

                        pixelSize: 1.5,
                        child: Text('Series'),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Text(
                    'FOR YOU',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                      decoration: TextDecoration.underline,
                    ),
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
                      : isMovie == true
                      ? RecommendedMovieCarouesl()
                      : RecommendedTvCorousel(),

                  SizedBox(height: 26),
                  Text(
                    'TRENDING',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                      decoration: TextDecoration.underline,
                    ),
                  ),

                  trendingTv.isEmpty
                      ? Text('dddddddd')
                      : isMovie
                      ? MovieCarousel()
                      : TvCarousel(),
                  SizedBox(height: 26),
                  Text(
                    'POPULAR',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  popularTv.isEmpty
                      ? Text('dddddddd')
                      : isMovie
                      ? PopularMovieCarousel()
                      : PopularTvCarousel(),
                  SizedBox(height: 100),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
