import 'package:flutter/material.dart';
import 'package:watchie/const.dart';
import 'package:watchie/data/notifiers.dart';

class Details extends StatefulWidget {
  final Media media;

  const Details({super.key, required this.media});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  void addWatched(Media media) {
    setState(() {
      if (!watchedMovies.contains(media) && media.mediaType == "movie") {
        watchedMovies.add(media);
      } else if (watchedMovies.contains(media) && media.mediaType == "movie") {
        watchedMovies.remove(media);
      }
      if (!watchedTvs.contains(media) && media.mediaType == "tv") {
        watchedTvs.add(media);
      } else if (watchedTvs.contains(media) && media.mediaType == "tv") {
        watchedTvs.remove(media);
      }
      if (watchlistTv.contains(media) && media.mediaType == "tv") {
        watchlistTv.remove(media);
      }
      if (watchlistMovie.contains(media) && media.mediaType == "movie") {
        watchlistMovie.remove(media);
      }
      print(
        "watched movies: ${watchedMovies.length}  watched tvs: ${watchedTvs.length} ",
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Details'),
        leading: IconButton(
          onPressed: () {
            setState(() {
              Navigator.pop(context);
            });
          },
          icon: Icon(Icons.navigate_before_rounded),
        ),
        actions: [
          IconButton(
            onPressed: () {
              addWatched(widget.media);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  behavior: SnackBarBehavior.floating,

                  duration: Duration(seconds: 2),
                  content: Text(
                    '${widget.media.title} added to your watchedlist',
                  ),
                ),
              );
              watched.value++;
            },
            icon:
                !watchedMovies.contains(widget.media) &&
                    !watchedTvs.contains(widget.media)
                ? Icon(Icons.remove_red_eye_rounded)
                : Icon(Icons.remove),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Hero(
              tag: widget.media.id,
              child: Card(
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(10),
                  child: Image.network(
                    widget.media.poster,
                    loadingBuilder: (context, child, loadingProgress) {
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
                    errorBuilder: (context, error, stackTrace) => Center(
                      child: Image.asset('assets/images/no_image.jpg'),
                    ),
                  ),
                ),
              ),
            ),
            Card(
              elevation: 20,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.media.title),
                    Text(widget.media.genres.join(' . ')),
                    Row(
                      children: [
                        Icon(Icons.star_rounded, color: Colors.amber),
                        Text(widget.media.rating.toStringAsFixed(1)),
                      ],
                    ),
                    Text(widget.media.year.toString()),
                    Text(widget.media.description),
                  ],
                ),
              ),
            ),
            watchlistTv.contains(widget.media) ||
                    watchlistMovie.contains(widget.media) ||
                    watchedMovies.contains(widget.media) ||
                    watchedTvs.contains(widget.media)
                ? Text('')
                : FilledButton(
                    onPressed: () {
                      setState(() {
                        if (!watchlistMovie.contains(widget.media) &&
                            widget.media.mediaType == "movie") {
                          watchlistMovie.add(widget.media);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${widget.media.title} added to your watchlist',
                              ),
                            ),
                          );
                        } else if (!watchlistTv.contains(widget.media) &&
                            widget.media.mediaType == "tv") {
                          watchlistTv.add(widget.media);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              behavior: SnackBarBehavior.floating,
                              duration: Duration(seconds: 2),
                              content: Text(
                                '${widget.media.title} added to your watchlist',
                              ),
                            ),
                          );
                        }
                        watched.value++;
                      });
                    },
                    style: FilledButton.styleFrom(),
                    child: Text('Add to watchlist'),
                  ),
          ],
        ),
      ),
    );
  }
}
