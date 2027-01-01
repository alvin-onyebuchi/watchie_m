import 'package:flutter/material.dart';
import 'package:pixelarticons/pixel.dart';
import 'package:watchie/const.dart';
import 'package:watchie/data/notifiers.dart';
import 'package:watchie/widgets/pixels/Pixel_circular_progress_indicator.dart';
import 'package:watchie/widgets/pixels/pixel_botton.dart';
import 'package:watchie/widgets/pixels/pixel_button_expandable.dart';
import 'package:watchie/widgets/pixels/pixel_container.dart';
import 'package:watchie/widgets/pixels/pixel_snackbar.dart';

class Details extends StatefulWidget {
  final Media media;

  const Details({super.key, required this.media});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  bool alreadyExist(List<Media> list, Media media) {
    return list.any((element) => element.id == media.id);
  }

  void addWatched(Media media) {
    setState(() {
      if (media.mediaType == "movie" && !alreadyExist(watchedMovies, media)) {
        watchedMovies.add(media);
      } else if (media.mediaType == "movie" &&
          alreadyExist(watchedMovies, media)) {
        watchedMovies.remove(media);
      }
      if (media.mediaType == "tv" && !alreadyExist(watchedTvs, media)) {
        watchedTvs.add(media);
      } else if (media.mediaType == "tv" && alreadyExist(watchedTvs, media)) {
        watchedTvs.remove(media);
      }
      if (media.mediaType == "tv" && alreadyExist(watchlistTv, media)) {
        watchlistTv.remove(media);
      }
      if (media.mediaType == "movie" && alreadyExist(watchlistMovie, media)) {
        watchlistMovie.remove(media);
      }
      debugPrint(
        "watched movies: ${watchedMovies.length}  watched tvs: ${watchedTvs.length} ",
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 244, 219),
      appBar: AppBar(
        toolbarHeight: 40,
        backgroundColor: const Color.fromARGB(255, 255, 244, 219),
        centerTitle: true,
        title: PixelContainer(
          color: Color.fromARGB(255, 245, 24, 24),
          padding: EdgeInsets.all(0),
          width: 180,
          pixelSize: 2,
          child: Center(
            child: Text(
              'OVERVIEW',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight(1000),
                color: const Color.fromARGB(255, 255, 244, 219),
              ),
            ),
          ),
        ),
        leading: PixelButtonM(
          onPressed: () => Navigator.pop(context),
          color: Color.fromARGB(255, 245, 24, 24),
          pixelSize: 2,
          child: Icon(
            Icons.arrow_back_ios_new,
            color: const Color.fromARGB(255, 255, 244, 219),
          ),
        ),
        actions: [
          PixelButtonM(
            onPressed: () {
              addWatched(widget.media);

              if (!alreadyExist(watchedMovies, widget.media) &&
                  !alreadyExist(watchedTvs, widget.media)) {
                showPixelSnackBar(
                  context,
                  message: 'Removed from your watched list',
                  icon: const Icon(Pixel.cancel),
                  pixelSize: 2,
                  duration: Duration(seconds: 2),
                );
              } else {
                showPixelSnackBar(
                  context,
                  message: 'Added to your watched list',
                  icon: const Icon(Pixel.bookmark),
                  pixelSize: 2,
                  duration: Duration(seconds: 2),
                );
              }
              watched.value++;
            },
            color: Color.fromARGB(255, 245, 24, 24),
            pixelSize: 2,
            child:
                !alreadyExist(watchedMovies, widget.media) &&
                    !alreadyExist(watchedTvs, widget.media)
                ? Icon(
                    Icons.remove_red_eye_rounded,
                    color: const Color.fromARGB(255, 255, 244, 219),
                  )
                : Icon(
                    Icons.remove,
                    color: const Color.fromARGB(255, 255, 244, 219),
                  ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(10),
                      child: Image.network(
                        widget.media.poster,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) {
                            return child;
                          }
                          return Center(
                            child: PixelCircularProgressIndicator(
                              color: Colors.red,
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) => Center(
                          child: Image.asset('assets/images/no_image.jpg'),
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        PixelContainer(
                          color: Color.fromARGB(178, 245, 24, 24),
                          padding: EdgeInsets.all(2),
                          pixelSize: 1,
                          width: 60,
                          child: Row(
                            children: [
                              Icon(
                                Icons.star_rounded,
                                color: Colors.amber,
                                size: 20,
                              ),

                              Text(
                                widget.media.rating.toStringAsFixed(1),

                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: const Color.fromARGB(
                                    255,
                                    255,
                                    244,
                                    219,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SelectableText(
                      widget.media.title.toUpperCase(),
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight(1000),
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      '(${widget.media.year})',
                      style: TextStyle(
                        fontWeight: FontWeight(100),
                        fontSize: 10,
                        color: Colors.black,
                      ),
                    ),
                    Wrap(
                      children: widget.media.genres.map((e) {
                        return Card(
                          color: Colors.grey,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              e,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight(500),
                                color: Color.fromARGB(255, 168, 3, 3),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    Text(
                      widget.media.description,
                      style: TextStyle(
                        fontFamily: 'roboto',
                        fontWeight: FontWeight(500),
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),

              watchedMovies.contains(widget.media) ||
                      watchedTvs.contains(widget.media)
                  ? Text('')
                  : Center(
                      child: PixelButtonM(
                        pixelSize: 2,
                        onPressed: () {
                          setState(() {
                            if (alreadyExist(watchlistMovie, widget.media) ||
                                alreadyExist(watchlistTv, widget.media)) {
                              watchlistMovie.remove(widget.media);
                              showPixelSnackBar(
                                context,
                                message: 'removed from your watchlist',
                                icon: Icon(Pixel.cancel),
                              );
                            } else if (!alreadyExist(
                                  watchlistMovie,
                                  widget.media,
                                ) &&
                                widget.media.mediaType == "movie") {
                              watchlistMovie.add(widget.media);
                              showPixelSnackBar(
                                context,
                                message: 'added to watchlist',
                                icon: Icon(Pixel.bookmark),
                              );
                            }
                            if (!alreadyExist(watchlistTv, widget.media) &&
                                widget.media.mediaType == "tv") {
                              watchlistTv.add(widget.media);
                              showPixelSnackBar(
                                context,
                                message: 'added to watchlist',
                                icon: Icon(Pixel.bookmark),
                              );
                            }
                          });
                        },
                        color: Color.fromARGB(255, 245, 24, 24),
                        child:
                            alreadyExist(watchlistMovie, widget.media) ||
                                alreadyExist(watchlistTv, widget.media)
                            ? Text('delete from list')
                            : Text('Add to watchlist'),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
