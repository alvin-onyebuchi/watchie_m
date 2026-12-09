import 'dart:async';

import 'package:flutter/material.dart';
import 'package:watchie/const.dart';
import 'package:watchie/data/search_engine.dart';
import 'package:watchie/widgets/media_card.dart';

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
        toolbarHeight: 100,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Search"),
            SearchBar(
              hintText: 'Search...',
              leading: Icon(Icons.search_rounded),
              onChanged: onSearchChanged,
            ),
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
                            const Center(child: CircularProgressIndicator()),
                          ],
                        )
                      : searchError != null
                      ? Center(child: Text(searchError!))
                      : movieSearchResults.isEmpty && tvSearchResults.isEmpty
                      ? Center(child: Text('Search for movies'))
                      : SingleChildScrollView(
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    TextButton(
                                      onPressed: () {
                                        setState(() {
                                          isSearchMovie = true;
                                        });
                                      },
                                      style: TextButton.styleFrom(
                                        foregroundColor: isSearchMovie == true
                                            ? Colors.white
                                            : Color.fromARGB(68, 255, 254, 254),
                                      ),
                                      child: Text(
                                        "Movie",
                                        style: TextStyle(fontSize: 10),
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    TextButton(
                                      onPressed: () {
                                        setState(() {
                                          isSearchMovie = false;
                                        });
                                      },
                                      style: TextButton.styleFrom(
                                        foregroundColor: isSearchMovie == false
                                            ? Colors.white
                                            : Color.fromARGB(68, 255, 254, 254),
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
                                  return MediaCard(
                                    media: isSearchMovie == true
                                        ? movieSearchResults[index]
                                        : tvSearchResults[index],
                                  );
                                },
                              ),
                            ],
                          ),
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
