import 'package:flutter/material.dart';
import 'package:watchie/const.dart';
import 'package:watchie/pages/details.dart';
import 'package:watchie/widgets/pixels/Pixel_circular_progress_indicator.dart';
import 'package:watchie/widgets/pixels/pixel_container.dart';

class TvCarousel extends StatefulWidget {
  const TvCarousel({super.key, required});

  @override
  State<TvCarousel> createState() => _TvCarouselState();
}

class _TvCarouselState extends State<TvCarousel> {
  @override
  Widget build(BuildContext context) {
    return PixelContainer(
      padding: EdgeInsets.all(0),
      color: Color.fromARGB(255, 245, 24, 24),
      child: SizedBox(
        height: 170,
        child: CarouselView(
          shape: ContinuousRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20),
          ),
          itemExtent: 120,
          itemSnapping: true,
          onTap: (index) {
            setState(() {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return Details(media: trendingTv[index]);
                  },
                ),
              );
            });
          },

          children: List.generate(trendingTv.length, (index) {
            return Card(
              color: Colors.grey,
              shape: Border.all(style: BorderStyle.none),
              margin: EdgeInsets.all(0),
              child: ClipRRect(
                child: Image.network(
                  trendingTv[index].poster,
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
