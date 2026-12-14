import 'package:flutter/material.dart';
import 'package:pixelarticons/pixel.dart';
import 'package:pixelify_flutter/pixelify_flutter.dart';
import 'package:watchie/const.dart';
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
      //backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          'ADD PREFERENCES',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight(1000),
            color: Colors.black,
          ),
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
                                  ? const Color.fromARGB(216, 255, 17, 0)
                                  : Colors.white,
                              textColor: movieGenres.contains('Action')
                                  ? Colors.white
                                  : const Color.fromARGB(216, 255, 17, 0),
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Pixel Alpaca Action Hero.png',
                                    filterQuality: FilterQuality.none,
                                    height: 60,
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
                                  ? const Color.fromARGB(216, 255, 17, 0)
                                  : Colors.white,
                              textColor: movieGenres.contains('Horror')
                                  ? Colors.white
                                  : const Color.fromARGB(216, 255, 17, 0),
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Spooky Ghost Alpaca Mascot.png',
                                    filterQuality: FilterQuality.none,
                                    height: 60,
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
                                  ? const Color.fromARGB(216, 255, 17, 0)
                                  : Colors.white,
                              textColor: movieGenres.contains('Thriller')
                                  ? Colors.white
                                  : const Color.fromARGB(216, 255, 17, 0),
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Pixel Alpaca Detective with Flashlight.png',
                                    height: 60,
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
                                  ? const Color.fromARGB(216, 255, 17, 0)
                                  : Colors.white,
                              textColor: movieGenres.contains('Comedy')
                                  ? Colors.white
                                  : const Color.fromARGB(216, 255, 17, 0),
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Laughing Alpaca Comedy Icon.png',
                                    height: 60,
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
                                  ? const Color.fromARGB(216, 255, 17, 0)
                                  : Colors.white,
                              textColor: movieGenres.contains('War')
                                  ? Colors.white
                                  : const Color.fromARGB(216, 255, 17, 0),
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Battle Llama_ Redline Assault.png',
                                    height: 60,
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
                                  ? const Color.fromARGB(216, 255, 17, 0)
                                  : Colors.white,
                              textColor: movieGenres.contains('Romance')
                                  ? Colors.white
                                  : const Color.fromARGB(216, 255, 17, 0),
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Winking Alpaca Hugging a Heart.png',
                                    height: 60,
                                    filterQuality: FilterQuality.none,
                                  ),
                                  Text(
                                    'Romance',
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
                                  ? const Color.fromARGB(216, 255, 17, 0)
                                  : Colors.white,
                              textColor: movieGenres.contains('Sci-fi')
                                  ? Colors.white
                                  : const Color.fromARGB(216, 255, 17, 0),
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Cyberpunk Alpaca Hologram Hero.png',
                                    height: 60,
                                    filterQuality: FilterQuality.none,
                                  ),
                                  Text(
                                    'Sci-fi',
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
                                  ? const Color.fromARGB(216, 255, 17, 0)
                                  : Colors.white,
                              textColor: movieGenres.contains('Drama')
                                  ? Colors.white
                                  : const Color.fromARGB(216, 255, 17, 0),
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Tearful Vicuña Drama Mascot.png',
                                    height: 60,
                                    filterQuality: FilterQuality.none,
                                  ),
                                  Text(
                                    'Drama',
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
                                  ? const Color.fromARGB(216, 255, 17, 0)
                                  : Colors.white,
                              textColor: movieGenres.contains('Animation')
                                  ? Colors.white
                                  : const Color.fromARGB(216, 255, 17, 0),
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/Pixel-Art Alpaca Cinema Emotes.gif',
                                    height: 60,
                                    filterQuality: FilterQuality.none,
                                  ),
                                  Text(
                                    'Animation',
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

                              activeColor: const Color.fromARGB(
                                216,
                                255,
                                17,
                                0,
                              ),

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
                color: const Color.fromARGB(216, 255, 17, 0),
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
                          await getTrendingTv();
                          if (!mounted) return;

                          await getTrending();
                          if (!mounted) return;

                          await recommendationMovie();
                          if (!mounted) return;
                          await recommendationTv();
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
