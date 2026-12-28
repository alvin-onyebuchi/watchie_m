import 'package:flutter/material.dart';
import 'package:pixelarticons/pixel.dart';
import 'package:pixelify_flutter/pixelify_flutter.dart';

import 'package:watchie/const.dart';
import 'package:watchie/data/popular_engine.dart';
import 'package:watchie/data/recommendation_engine.dart';
import 'package:watchie/data/trending_engine.dart';
import 'package:watchie/view/widget_tree.dart';
import 'package:watchie/widgets/pixels/Pixel_circular_progress_indicator.dart';
import 'package:watchie/widgets/pixels/pixel_botton.dart';
import 'package:watchie/widgets/pixels/pixel_button_unclickable.dart';
import 'package:watchie/widgets/pixels/pixel_container.dart';

class Onbording extends StatefulWidget {
  const Onbording({super.key});

  @override
  State<Onbording> createState() => _OnbordingState();
}

class _OnbordingState extends State<Onbording> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 244, 219),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 255, 244, 219),
        title: Wrap(
          crossAxisAlignment: .center,
          children: [
            Text(
              'ADD',
              style: TextStyle(
                fontWeight: FontWeight(1000),
                color: Color.fromARGB(255, 245, 24, 24),
              ),
            ),
            SizedBox(width: 5),
            PixelContainer(
              color: Color.fromARGB(255, 245, 24, 24),
              padding: EdgeInsets.all(0),
              pixelSize: 2,
              width: 150,
              child: Text(
                'TASTES',
                style: TextStyle(
                  fontWeight: FontWeight(1000),
                  color: const Color.fromARGB(255, 255, 244, 219),
                ),
              ),
            ),
          ],
        ),

        //actions: [TextButton(onPressed: () {}, child: Text('Skip'))],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PixelContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'What Genres do you like?',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Wrap(
                          runSpacing: 5,
                          spacing: 5,
                          children: [
                            PixelButtonM(
                              pixelSize: 3,
                              onPressed: () {
                                setState(() {
                                  addGenreMovie('Action');
                                  addGenreTv('Action & Adventure');

                                  print("movie $movieGenres");
                                  print("tv $tvGenres");
                                });
                              },

                              color: movieGenres.contains('Action')
                                  ? Color.fromARGB(255, 245, 24, 24)
                                  : const Color.fromARGB(255, 218, 210, 199),

                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Pixel Art Fist Impact Badge.png',
                                    height: 30,
                                    filterQuality: FilterQuality.none,
                                  ),
                                  Text(
                                    'ACTION',
                                    style: Textstyle.buttonTextstyle,
                                  ),
                                ],
                              ),
                            ),

                            PixelButtonM(
                              pixelSize: 3,
                              onPressed: () {
                                setState(() {
                                  addGenreMovie('Horror');

                                  print("movie $movieGenres");
                                  print("tv $tvGenres");
                                });
                              },

                              color: movieGenres.contains('Horror')
                                  ? Color.fromARGB(255, 245, 24, 24)
                                  : const Color.fromARGB(255, 218, 210, 199),

                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Pixel Art Ghost with Glowing Red Eyes.png',
                                    filterQuality: FilterQuality.none,
                                    height: 30,
                                  ),
                                  Text(
                                    'HORROR',
                                    style: Textstyle.buttonTextstyle,
                                  ),
                                ],
                              ),
                            ),

                            PixelButtonM(
                              pixelSize: 3,
                              onPressed: () {
                                setState(() {
                                  addGenreMovie('Thriller');

                                  print("movie $movieGenres");
                                  print("tv $tvGenres");
                                });
                              },

                              color: movieGenres.contains('Thriller')
                                  ? Color.fromARGB(255, 245, 24, 24)
                                  : const Color.fromARGB(255, 218, 210, 199),

                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Menacing Red Pixel Eye.png',
                                    height: 30,
                                    filterQuality: .none,
                                  ),

                                  Text(
                                    'THRILLER',
                                    style: Textstyle.buttonTextstyle,
                                  ),
                                ],
                              ),
                            ),
                            PixelButtonM(
                              pixelSize: 3,
                              onPressed: () {
                                setState(() {
                                  addGenreMovie('Comedy');
                                  addGenreTv('Comedy');

                                  print("movie $movieGenres");
                                  print("tv $tvGenres");
                                });
                              },

                              color: movieGenres.contains('Comedy')
                                  ? Color.fromARGB(255, 245, 24, 24)
                                  : const Color.fromARGB(255, 218, 210, 199),

                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Pixel Art Laughing Theatre Mask.png',
                                    height: 30,
                                    filterQuality: FilterQuality.none,
                                  ),
                                  Text(
                                    'COMEDY',
                                    style: Textstyle.buttonTextstyle,
                                  ),
                                ],
                              ),
                            ),
                            PixelButtonM(
                              pixelSize: 3,
                              onPressed: () {
                                setState(() {
                                  addGenreMovie('War');
                                  addGenreTv('War & Politics');

                                  print("movie $movieGenres");
                                  print("tv $tvGenres");
                                });
                              },

                              color: movieGenres.contains('War')
                                  ? Color.fromARGB(255, 245, 24, 24)
                                  : const Color.fromARGB(255, 218, 210, 199),

                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Pixel Art Combat Gear Emblem.png',
                                    height: 30,
                                    filterQuality: FilterQuality.none,
                                  ),
                                  Text('WAR', style: Textstyle.buttonTextstyle),
                                ],
                              ),
                            ),
                            PixelButtonM(
                              pixelSize: 3,
                              onPressed: () {
                                setState(() {
                                  addGenreMovie('Romance');

                                  print("movie $movieGenres");
                                  print("tv $tvGenres");
                                });
                              },

                              color: movieGenres.contains('Romance')
                                  ? Color.fromARGB(255, 245, 24, 24)
                                  : const Color.fromARGB(255, 218, 210, 199),

                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Pixel Heart and Rose Emblem.png',
                                    height: 30,
                                    filterQuality: FilterQuality.none,
                                  ),
                                  Text(
                                    'ROMANCE',
                                    style: Textstyle.buttonTextstyle,
                                  ),
                                ],
                              ),
                            ),
                            PixelButtonM(
                              pixelSize: 3,
                              onPressed: () {
                                setState(() {
                                  addGenreMovie('Sci-fi');
                                  addGenreTv('Sci-Fi & Fantasy');

                                  print("movie $movieGenres");
                                  print("tv $tvGenres");
                                });
                              },

                              color: movieGenres.contains('Sci-fi')
                                  ? Color.fromARGB(255, 245, 24, 24)
                                  : const Color.fromARGB(255, 218, 210, 199),

                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Neon Pixel Spaceship Icon.png',
                                    height: 30,
                                    filterQuality: FilterQuality.none,
                                  ),
                                  Text(
                                    'SCI-FI',
                                    style: Textstyle.buttonTextstyle,
                                  ),
                                ],
                              ),
                            ),
                            PixelButtonM(
                              pixelSize: 3,
                              onPressed: () {
                                setState(() {
                                  addGenreMovie('Drama');
                                  addGenreTv('Drama');

                                  print("movie $movieGenres");
                                  print("tv $tvGenres");
                                });
                              },

                              color: movieGenres.contains('Drama')
                                  ? Color.fromARGB(255, 245, 24, 24)
                                  : const Color.fromARGB(255, 218, 210, 199),

                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Pixel Art Comedy and Tragedy Masks.png',
                                    height: 30,
                                    filterQuality: FilterQuality.none,
                                  ),
                                  Text(
                                    'DRAMA',
                                    style: Textstyle.buttonTextstyle,
                                  ),
                                ],
                              ),
                            ),
                            PixelButtonM(
                              pixelSize: 3,
                              onPressed: () {
                                setState(() {
                                  addGenreMovie('Animation');
                                  addGenreTv('Animation');

                                  print("movie $movieGenres");
                                  print("tv $tvGenres");
                                });
                              },

                              color: movieGenres.contains('Animation')
                                  ? Color.fromARGB(255, 245, 24, 24)
                                  : const Color.fromARGB(255, 218, 210, 199),

                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Pixel Art Animation Flipbook Icon.png',
                                    height: 30,
                                    filterQuality: FilterQuality.none,
                                  ),
                                  Text(
                                    'ANIMATION',
                                    style: Textstyle.buttonTextstyle,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5),

                  PixelContainer(
                    child: Column(
                      children: [
                        Text(
                          'What release year do you prefer?',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        DropdownButton(
                          hint: Text('Choose year'),
                          value: yearRange,

                          isExpanded: true,
                          items: [
                            DropdownMenuItem(
                              value: 'Any year',
                              child: Text(
                                'Any year',
                                style: Textstyle.buttonTextstyle,
                              ),
                            ),
                            DropdownMenuItem(
                              value: '2020-2026',
                              child: Text(
                                '2020-2026',
                                style: Textstyle.buttonTextstyle,
                              ),
                            ),
                            DropdownMenuItem(
                              value: '2010-2019',
                              child: Text(
                                '2010-2019',
                                style: Textstyle.buttonTextstyle,
                              ),
                            ),
                            DropdownMenuItem(
                              value: '2000-2009',
                              child: Text(
                                '2000-2009',
                                style: Textstyle.buttonTextstyle,
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'Older',
                              child: Text(
                                'Older',
                                style: Textstyle.buttonTextstyle,
                              ),
                            ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              yearRange = value;
                              matchesYear(yearRange!);
                              print('$year1 $year2 $yearRange');
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5),

                  PixelContainer(
                    child: Column(
                      children: [
                        Text(
                          'What rating do you prefer?',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Column(
                          children: [
                            PixelSlider(
                              value: rating,

                              activeColor: Color.fromARGB(255, 245, 24, 24),

                              onChanged: (value) {
                                setState(() {
                                  rating = value;
                                });
                                debugPrint('$rating');
                              },
                            ),
                            SizedBox(height: 3),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Pixel.star, size: 20, color: Colors.amber),
                                Text(
                                  (rating * 10).toStringAsFixed(1),
                                  style: Textstyle.buttonTextstyle,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10),
              PixelButtonUnclickable(
                color: Color.fromARGB(255, 245, 24, 24),
                isExpanded: true,
                onPressed:
                    isLoading == false && movieGenres.isEmpty ||
                        rating == 0 ||
                        yearRange == null
                    ? null
                    : () async {
                        if (!mounted) return;

                        setState(() {
                          isLoading = true;
                        });
                        try {
                          await getPopularMovie();
                          if (!mounted) return;
                          await getPopularTv();
                          if (!mounted) return;

                          await recommendationMovie();
                          if (!mounted) return;
                          await recommendationTv();
                          if (!mounted) return;

                          await getTrendingMovie();
                          if (!mounted) return;

                          await getTrendingTv();
                          if (!mounted) return;

                          if (movieGenres.isNotEmpty &&
                              rating != 0 &&
                              yearRange != null) {
                            if (!mounted) return;

                            Navigator.pushReplacement(
                              // ignore: use_build_context_synchronously
                              context,
                              MaterialPageRoute(
                                builder: (context) => WidgetTree(),
                              ),
                            );
                          }
                        } finally {
                          if (mounted) {
                            setState(() {
                              isLoading = false;
                            });
                          }
                        }
                      },
                child: isLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: PixelCircularProgressIndicator(
                          color: Colors.white,
                        ),
                      )
                    : const Text('Continue'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
