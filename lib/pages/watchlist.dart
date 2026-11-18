import 'package:flutter/material.dart';
import 'package:watchie/const.dart';
import 'package:watchie/widgets/list_card.dart';

class Watchlist extends StatefulWidget {
  const Watchlist({super.key});

  @override
  State<Watchlist> createState() => _WatchlistState();
}

class _WatchlistState extends State<Watchlist> {
  bool isMovie = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Your watchlist'),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 8, right: 8),
          child: watchlistMovie.isNotEmpty || watchlistTv.isNotEmpty
              ? Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          TextButton(
                            onPressed: () {
                              setState(() {
                                isMovie = true;
                              });
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: isMovie == true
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
                                isMovie = false;
                              });
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: isMovie == false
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
                      physics: AlwaysScrollableScrollPhysics(),
                      itemCount: isMovie == true
                          ? watchlistMovie.length
                          : watchlistTv.length,
                      itemBuilder: (context, index) {
                        return ListCard(
                          media: isMovie == true
                              ? watchlistMovie[index]
                              : watchlistTv[index],
                        );
                      },
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(width: double.infinity),
                    Text("Your Watchlist is empty"),
                  ],
                ),
        ),
      ),
    );
  }
}
