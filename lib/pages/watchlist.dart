import 'package:flutter/material.dart';
import 'package:pixelarticons/pixelarticons.dart';
import 'package:watchie/const.dart';
import 'package:watchie/data/notifiers.dart';
import 'package:watchie/pages/details.dart';
import 'package:watchie/pages/media_list_page.dart';
import 'package:watchie/widgets/pixels/pixel_botton.dart';
import 'package:watchie/widgets/pixels/pixel_container.dart';

class Watchlist extends StatefulWidget {
  const Watchlist({super.key});

  @override
  State<Watchlist> createState() => _WatchlistState();
}

class _WatchlistState extends State<Watchlist> {
  bool isMovie = true;

  String listType = "Watchlist";
  String listType2 = "Watched";
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: watched,
      builder: (context, value, child) {
        return Scaffold(
          backgroundColor: const Color.fromARGB(255, 255, 244, 219),
          appBar: AppBar(
            backgroundColor: const Color.fromARGB(255, 255, 244, 219),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'YOUR',
                  style: TextStyle(
                    color: Color.fromARGB(255, 245, 24, 24),
                    fontWeight: FontWeight(1000),
                  ),
                ),
                PixelContainer(
                  color: Color.fromARGB(255, 245, 24, 24),
                  padding: EdgeInsets.all(0),
                  pixelSize: 2,
                  width: 120,
                  child: Center(
                    child: Text(
                      "LISTS",
                      style: TextStyle(
                        color: const Color.fromARGB(255, 255, 244, 219),
                        fontWeight: FontWeight(1000),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child:
                  watchedMovies.isNotEmpty ||
                      watchedTvs.isNotEmpty ||
                      watchlistMovie.isNotEmpty ||
                      watchlistTv.isNotEmpty
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        watchlistMovie.isEmpty && watchlistTv.isEmpty
                            ? Center(child: Text('data'))
                            : Column(
                                children: [
                                  Row(
                                    children: [
                                      PixelButtonM(
                                        onPressed: () {
                                          setState(() {
                                            isMovie = true;
                                          });
                                        },
                                        color: isMovie == true
                                            ? Color.fromARGB(255, 245, 24, 24)
                                            : const Color.fromARGB(
                                                255,
                                                255,
                                                244,
                                                219,
                                              ),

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
                                            : const Color.fromARGB(
                                                255,
                                                255,
                                                244,
                                                219,
                                              ),
                                        pixelSize: 1.5,
                                        child: Text('Series'),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        listType,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 10,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                      PixelButtonM(
                                        color: Color.fromARGB(255, 245, 24, 24),
                                        pixelSize: 1,

                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) {
                                                return MediaListPage(
                                                  list: isMovie == true
                                                      ? watchlistMovie
                                                      : watchlistTv,
                                                  listType: listType,
                                                );
                                              },
                                            ),
                                          );
                                        },
                                        child: Icon(
                                          Icons.arrow_forward_ios_rounded,
                                          size: 15,
                                        ),
                                      ),
                                    ],
                                  ),

                                  SizedBox(
                                    height: 150,
                                    child: CarouselView(
                                      shape: ContinuousRectangleBorder(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(0),
                                      ),
                                      onTap: (value) {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) {
                                              return Details(
                                                media: isMovie
                                                    ? watchlistMovie[value]
                                                    : watchlistTv[value],
                                              );
                                            },
                                          ),
                                        );
                                      },

                                      itemExtent: 100,
                                      itemSnapping: true,
                                      children: List.generate(
                                        isMovie == true
                                            ? watchlistMovie.length
                                            : watchlistTv.length,
                                        (index) {
                                          return Card(
                                            //shape: Border.all(style: BorderStyle.none),
                                            margin: EdgeInsets.all(0),
                                            child: ClipRRect(
                                              child: Image.network(
                                                isMovie == true
                                                    ? watchlistMovie[index]
                                                          .poster
                                                    : watchlistTv[index].poster,
                                                fit: BoxFit.cover,
                                                loadingBuilder:
                                                    (
                                                      context,
                                                      child,
                                                      loadingProgress,
                                                    ) {
                                                      if (loadingProgress ==
                                                          null) {
                                                        return child;
                                                      }
                                                      return Center(
                                                        child:
                                                            CircularProgressIndicator(
                                                              color: Colors.red,
                                                              strokeWidth: 2,
                                                            ),
                                                      );
                                                    },
                                                errorBuilder:
                                                    (
                                                      context,
                                                      error,
                                                      stackTrace,
                                                    ) => Center(
                                                      child: Icon(
                                                        Icons.broken_image,
                                                      ),
                                                    ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                        SizedBox(height: 10),
                        watchedMovies.isEmpty && watchedTvs.isEmpty
                            ? Center(child: Text('data'))
                            : Column(
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        listType2,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 10,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                      PixelButtonM(
                                        color: Color.fromARGB(255, 245, 24, 24),

                                        pixelSize: 1,
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) {
                                                return MediaListPage(
                                                  list: isMovie == true
                                                      ? watchedMovies
                                                      : watchedTvs,
                                                  listType: listType2,
                                                );
                                              },
                                            ),
                                          );
                                        },
                                        child: Icon(
                                          Icons.arrow_forward_ios_rounded,
                                          size: 15,
                                        ),
                                      ),
                                    ],
                                  ),

                                  SizedBox(
                                    height: 150,
                                    child: CarouselView(
                                      shape: ContinuousRectangleBorder(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(0),
                                      ),
                                      onTap: (value) {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) {
                                              return Details(
                                                media: isMovie
                                                    ? watchedMovies[value]
                                                    : watchedTvs[value],
                                              );
                                            },
                                          ),
                                        );
                                      },
                                      itemExtent: 100,
                                      itemSnapping: true,
                                      children: List.generate(
                                        isMovie == true
                                            ? watchedMovies.length
                                            : watchedTvs.length,
                                        (index) {
                                          return Card(
                                            //  shape: Border.all(style: BorderStyle.none),
                                            margin: EdgeInsets.all(0),
                                            child: ClipRRect(
                                              child: Image.network(
                                                isMovie == true
                                                    ? watchedMovies[index]
                                                          .poster
                                                    : watchedTvs[index].poster,
                                                fit: BoxFit.cover,
                                                loadingBuilder:
                                                    (
                                                      context,
                                                      child,
                                                      loadingProgress,
                                                    ) {
                                                      if (loadingProgress ==
                                                          null) {
                                                        return child;
                                                      }
                                                      return Center(
                                                        child:
                                                            CircularProgressIndicator(
                                                              color: Colors.red,
                                                              strokeWidth: 2,
                                                            ),
                                                      );
                                                    },
                                                errorBuilder:
                                                    (
                                                      context,
                                                      error,
                                                      stackTrace,
                                                    ) => Center(
                                                      child: Icon(
                                                        Icons.broken_image,
                                                      ),
                                                    ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                        SizedBox(height: 100),
                      ],
                    )
                  : Center(child: Text("Your lists are empty")),
            ),
          ),
        );
      },
    );
  }
}
