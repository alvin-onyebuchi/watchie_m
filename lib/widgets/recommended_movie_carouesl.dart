import 'package:flutter/material.dart';
import 'package:watchie/const.dart';
import 'package:watchie/pages/details.dart';
import 'package:watchie/widgets/pixels/Pixel_circular_progress_indicator.dart';
import 'package:watchie/widgets/pixels/pixel_container.dart';

class RecommendedMovieCarouesl extends StatefulWidget {
  const RecommendedMovieCarouesl({super.key});

  @override
  State<RecommendedMovieCarouesl> createState() =>
      _RecommendedMovieCaroueslState();
}

class _RecommendedMovieCaroueslState extends State<RecommendedMovieCarouesl> {
  @override
  Widget build(BuildContext context) {
    return PixelContainer(
      color: Color.fromARGB(115, 245, 24, 24),
      padding: EdgeInsets.all(0),
      child: SizedBox(
        height: 150,
        child: CarouselView(
          shape: ContinuousRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20),
          ),
          itemExtent: 100,
          itemSnapping: true,
          onTap: (index) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return Details(media: recommendedMovie[index]);
                },
              ),
            );
          },

          children: List.generate(recommendedMovie.length, (index) {
            return Card(
              color: Colors.grey,
              shape: Border.all(style: BorderStyle.none),
              margin: EdgeInsets.all(0),
              child: ClipRRect(
                child: Image.network(
                  recommendedMovie[index].poster,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    }
                    return Center(
                      child: PixelCircularProgressIndicator(color: Colors.red),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) =>
                      Center(child: Icon(Icons.broken_image)),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
