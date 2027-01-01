import 'dart:async';

import 'package:flutter/material.dart';
import 'package:watchie/const.dart';
import 'package:watchie/data/search_engine.dart';
import 'package:watchie/widgets/media_card.dart';
import 'package:watchie/widgets/pixels/Pixel_circular_progress_indicator.dart';
import 'package:watchie/widgets/pixels/pixel_botton.dart';
import 'package:watchie/widgets/pixels/pixel_container.dart';
import 'package:watchie/widgets/pixels/pixel_searchbar.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String searchQuery = '';
  List<Media> movieSearchResults = [];
  List<Media> tvSearchResults = [];
  Timer? searchDebounce;
  int searchRequedtId = 0;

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
        searchError = 'no search result';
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
      backgroundColor: const Color.fromARGB(255, 255, 244, 219),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 244, 219),
        toolbarHeight: 100,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            PixelContainer(
              color: Color.fromARGB(255, 245, 24, 24),
              padding: EdgeInsets.all(0),
              width: 190,
              pixelSize: 2,
              child: Center(
                child: Text(
                  "EXPLORE",
                  style: TextStyle(
                    fontWeight: FontWeight(1000),
                    color: const Color.fromARGB(255, 255, 244, 219),
                  ),
                ),
              ),
            ),
            SizedBox(height: 5),
            PixelSearchBar(onChanged: onSearchChanged, pixelSize: 2),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  isSearching
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: 20),
                            const Center(
                              child: PixelCircularProgressIndicator(
                                color: Color.fromARGB(255, 245, 24, 24),
                              ),
                            ),
                          ],
                        )
                      : searchError != null
                      ? Center(child: Text(searchError!))
                      : movieSearchResults.isEmpty && tvSearchResults.isEmpty
                      ? Center(child: Text('Search for movies'))
                      : Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 4.0,
                                right: 4,
                                bottom: 10,
                              ),
                              child: Row(
                                children: [
                                  PixelButtonM(
                                    onPressed: () {
                                      setState(() {
                                        isSearchMovie = true;
                                      });
                                    },

                                    pixelSize: 2,
                                    color: isSearchMovie == true
                                        ? Color.fromARGB(255, 245, 24, 24)
                                        : const Color.fromARGB(
                                            255,
                                            255,
                                            244,
                                            219,
                                          ),
                                    child: Text(
                                      "Movie",
                                      style: TextStyle(fontSize: 10),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  PixelButtonM(
                                    onPressed: () {
                                      setState(() {
                                        isSearchMovie = false;
                                      });
                                    },

                                    pixelSize: 2,
                                    color: isSearchMovie == false
                                        ? Color.fromARGB(255, 245, 24, 24)
                                        : const Color.fromARGB(
                                            255,
                                            255,
                                            244,
                                            219,
                                          ),

                                    child: Text(
                                      "Series",
                                      style: TextStyle(fontSize: 10),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: isSearchMovie == true
                                  ? movieSearchResults.length
                                  : tvSearchResults.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 5),
                                  child: MediaCard(
                                    media: isSearchMovie == true
                                        ? movieSearchResults[index]
                                        : tvSearchResults[index],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
