import 'package:flutter/material.dart';
import 'package:pixelarticons/pixel.dart';
import 'package:watchie/const.dart';
import 'package:watchie/pages/details.dart';
import 'package:watchie/widgets/pixels/Pixel_circular_progress_indicator.dart';
import 'package:watchie/widgets/pixels/pixel_container.dart';

class ListCard extends StatelessWidget {
  final Media media;
  const ListCard({super.key, required this.media});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return Details(media: media);
              },
            ),
          );
        },
        child: PixelContainer(
          color: const Color.fromARGB(255, 218, 210, 199),
          padding: EdgeInsets.all(0),
          pixelSize: 1,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(10),
                child: Image.network(
                  media.poster,
                  height: 50,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    }
                    return Center(
                      child: PixelCircularProgressIndicator(color: Colors.red),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) => Center(
                    child: Image.asset(
                      'assets/images/no_image.jpg',
                      height: 100,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      children: [
                        Text(
                          media.title,
                          style: TextStyle(
                            fontWeight: FontWeight(1000),
                            color: Colors.black,
                          ),
                          maxLines: 2,
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        Text(
                          media.year.toString(),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 2),

                        PixelContainer(
                          color: Color.fromARGB(71, 245, 24, 24),
                          padding: EdgeInsets.all(0),
                          pixelSize: 1,
                          width: 50,
                          child: FittedBox(
                            child: Row(
                              children: [
                                Icon(
                                  Icons.star_rounded,
                                  color: Colors.amber,
                                  size: 20,
                                ),

                                Text(
                                  media.rating.toStringAsFixed(1),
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
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(mainAxisAlignment: MainAxisAlignment.start, children: [
                   
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
