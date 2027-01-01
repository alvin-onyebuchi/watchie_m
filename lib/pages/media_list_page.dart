import 'package:flutter/material.dart';
import 'package:pixelarticons/pixel.dart';
import 'package:watchie/const.dart';
import 'package:watchie/data/notifiers.dart';
import 'package:watchie/widgets/grid_view_widget.dart';
import 'package:watchie/widgets/list_card.dart';
import 'package:watchie/widgets/pixels/pixel_botton.dart';
import 'package:watchie/widgets/pixels/pixel_container.dart';

class MediaListPage extends StatefulWidget {
  final List<Media> list;
  final String listType;
  const MediaListPage({super.key, required this.list, required this.listType});

  @override
  State<MediaListPage> createState() => _MediaListPageState();
}

class _MediaListPageState extends State<MediaListPage> {
  bool isGridView = true;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: watched,
      builder: (context, value, child) {
        return Scaffold(
          backgroundColor: const Color.fromARGB(255, 255, 244, 219),
          appBar: AppBar(
            backgroundColor: const Color.fromARGB(255, 255, 244, 219),
            toolbarHeight: 40,
            centerTitle: true,
            title: PixelContainer(
              color: Color.fromARGB(255, 245, 24, 24),
              padding: EdgeInsets.all(0),
              pixelSize: 1,
              width: 300,

              child: Center(
                child: Text(
                  widget.listType.toUpperCase(),
                  style: TextStyle(
                    color: const Color.fromARGB(255, 255, 244, 219),
                    fontSize: 20,
                  ),
                ),
              ),
            ),
            leading: PixelButtonM(
              onPressed: () => Navigator.pop(context),
              color: Color.fromARGB(255, 245, 24, 24),
              pixelSize: 2,
              child: Icon(
                Pixel.arrowleft,
                color: const Color.fromARGB(255, 255, 244, 219),
              ),
            ),
          ),
          body: isGridView
              ? GridViewWidget(list: widget.list)
              : ListView.builder(
                  itemCount: widget.list.length,
                  itemBuilder: (BuildContext context, int index) {
                    return ListCard(media: widget.list[index]);
                  },
                ),
        );
      },
    );
  }
}
