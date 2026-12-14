import 'package:flutter/material.dart';
import 'package:pixelarticons/pixel.dart';
import 'package:watchie/data/notifiers.dart';
import 'package:watchie/widgets/pixels/pixel_navbar.dart';

class Pnav extends StatefulWidget {
  const Pnav({super.key});

  @override
  State<Pnav> createState() => _PnavState();
}

class _PnavState extends State<Pnav> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: navigationNotifier,
      builder: (BuildContext context, dynamic navigator, Widget? child) {
        return PixelNavBar(
          currentIndex: navigator,
          activeTabColor: const Color(0xFFE53935),
          onTap: (value) {
            navigationNotifier.value = value;
          },
          items: const [
            PixelNavItem(icon: Icon(Pixel.home), label: 'Movies'),
            PixelNavItem(icon: Icon(Pixel.search), label: 'Explore'),
            PixelNavItem(icon: Icon(Pixel.bookmark), label: 'Watchlist'),
          ],
        );
      },
    );
  }
}
