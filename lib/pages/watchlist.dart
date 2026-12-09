import 'package:flutter/material.dart';
import 'package:watchie/const.dart';
import 'package:watchie/data/notifiers.dart';
import 'package:watchie/pages/details.dart';
import 'package:watchie/pages/media_list_page.dart';

class Watchlist extends StatefulWidget {
  const Watchlist({super.key});

  @override
  State<Watchlist> createState() => _WatchlistState();
}

class _WatchlistState extends State<Watchlist> {
  bool isWatchMovie = true;
  bool isWatchedMovie = true;
  String listType = "Watchlist";
  String listType2 = "Watched";
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: watched,
      builder: (context, value, child) {
        return Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            title: Text("Your lists"),
            centerTitle: true,
            backgroundColor: Colors.black,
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              listType,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return MediaListPage(
                                        list: isWatchMovie == true
                                            ? watchlistMovie
                                            : watchlistTv,
                                        listType: listType,
                                      );
                                    },
                                  ),
                                );
                              },
                              icon: Icon(Icons.arrow_forward_ios_rounded),
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  isWatchMovie = true;
                                });
                              },
                              style: OutlinedButton.styleFrom(
                                backgroundColor: isWatchMovie == true
                                    ? Color.fromARGB(68, 255, 2, 2)
                                    : const Color.fromARGB(0, 0, 0, 0),
                                foregroundColor: Colors.white,
                              ),
                              child: Text("Movie"),
                            ),
                            SizedBox(width: 10),
                            OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  isWatchMovie = false;
                                });
                              },
                              style: OutlinedButton.styleFrom(
                                backgroundColor: isWatchMovie == false
                                    ? Color.fromARGB(68, 248, 248, 248)
                                    : const Color.fromARGB(0, 0, 0, 0),
                                foregroundColor: Colors.white,
                              ),
                              child: Text("Series"),
                            ),
                          ],
                        ),

                        SizedBox(
                          height: 170,
                          child: CarouselView(
                            shape: ContinuousRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(20),
                            ),
                            onTap: (value) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return Details(
                                      media: isWatchMovie
                                          ? watchlistMovie[value]
                                          : watchlistTv[value],
                                    );
                                  },
                                ),
                              );
                            },

                            itemExtent: 120,
                            itemSnapping: true,
                            children: List.generate(
                              isWatchMovie == true
                                  ? watchlistMovie.length
                                  : watchlistTv.length,
                              (index) {
                                return Card(
                                  //shape: Border.all(style: BorderStyle.none),
                                  margin: EdgeInsets.all(0),
                                  child: ClipRRect(
                                    child: Image.network(
                                      isWatchMovie == true
                                          ? watchlistMovie[index].poster
                                          : watchlistTv[index].poster,
                                      fit: BoxFit.cover,
                                      loadingBuilder:
                                          (context, child, loadingProgress) {
                                            if (loadingProgress == null) {
                                              return child;
                                            }
                                            return Center(
                                              child: CircularProgressIndicator(
                                                color: Colors.red,
                                                strokeWidth: 2,
                                              ),
                                            );
                                          },
                                      errorBuilder:
                                          (context, error, stackTrace) =>
                                              Center(
                                                child: Icon(Icons.broken_image),
                                              ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              listType2,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return MediaListPage(
                                        list: isWatchedMovie == true
                                            ? watchedMovies
                                            : watchedTvs,
                                        listType: listType2,
                                      );
                                    },
                                  ),
                                );
                              },
                              icon: Icon(Icons.arrow_forward_ios_rounded),
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  isWatchedMovie = true;
                                });
                              },
                              style: OutlinedButton.styleFrom(
                                backgroundColor: isWatchedMovie == true
                                    ? Color.fromARGB(68, 255, 2, 2)
                                    : const Color.fromARGB(0, 0, 0, 0),
                                foregroundColor: Colors.white,
                              ),
                              child: Text("Movie"),
                            ),
                            SizedBox(width: 10),
                            OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  isWatchedMovie = false;
                                });
                              },
                              style: OutlinedButton.styleFrom(
                                backgroundColor: isWatchedMovie == false
                                    ? Color.fromARGB(68, 248, 248, 248)
                                    : const Color.fromARGB(0, 0, 0, 0),
                                foregroundColor: Colors.white,
                              ),
                              child: Text("Series"),
                            ),
                          ],
                        ),

                        SizedBox(
                          height: 170,
                          child: CarouselView(
                            shape: ContinuousRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(20),
                            ),
                            onTap: (value) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return Details(
                                      media: isWatchedMovie
                                          ? watchedMovies[value]
                                          : watchedTvs[value],
                                    );
                                  },
                                ),
                              );
                            },
                            itemExtent: 120,
                            itemSnapping: true,
                            children: List.generate(
                              isWatchedMovie == true
                                  ? watchedMovies.length
                                  : watchedTvs.length,
                              (index) {
                                return Card(
                                  //  shape: Border.all(style: BorderStyle.none),
                                  margin: EdgeInsets.all(0),
                                  child: ClipRRect(
                                    child: Image.network(
                                      isWatchedMovie == true
                                          ? watchedMovies[index].poster
                                          : watchedTvs[index].poster,
                                      fit: BoxFit.cover,
                                      loadingBuilder:
                                          (context, child, loadingProgress) {
                                            if (loadingProgress == null) {
                                              return child;
                                            }
                                            return Center(
                                              child: CircularProgressIndicator(
                                                color: Colors.red,
                                                strokeWidth: 2,
                                              ),
                                            );
                                          },
                                      errorBuilder:
                                          (context, error, stackTrace) =>
                                              Center(
                                                child: Icon(Icons.broken_image),
                                              ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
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
