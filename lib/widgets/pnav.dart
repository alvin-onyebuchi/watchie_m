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
          pixelSize: 2,
          currentIndex: navigator,
          backgroundColor: const Color.fromARGB(255, 255, 244, 219),
          activeTabColor: Color.fromARGB(255, 245, 24, 24),
          onTap: (value) {
            navigationNotifier.value = value;
          },
          items: const [
            PixelNavItem(icon: Icon(Pixel.home), label: 'Home'),
            PixelNavItem(icon: Icon(Pixel.search), label: 'Explore'),
            PixelNavItem(icon: Icon(Pixel.bookmark), label: 'list'),
          ],
        );
      },
    );
  }
}
