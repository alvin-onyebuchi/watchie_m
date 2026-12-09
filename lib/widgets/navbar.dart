import 'package:flutter/material.dart';
import 'package:watchie/data/notifiers.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: navigationNotifier,
      builder: (context, navigator, child) {
        return NavigationBar(
          maintainBottomViewPadding: false,
          indicatorColor: Color.fromARGB(68, 255, 2, 2),
          labelPadding: EdgeInsets.all(10),
          height: 80,
          backgroundColor: Colors.black,
          onDestinationSelected: (value) {
            navigationNotifier.value = value;
          },
          selectedIndex: navigator,
          destinations: [
            NavigationDestination(
              icon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.search_rounded),
              label: 'Search',
            ),
            NavigationDestination(
              icon: Icon(Icons.list_rounded),
              label: 'List',
            ),
          ],
        );
      },
    );
  }
}
