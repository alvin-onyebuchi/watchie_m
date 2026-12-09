import 'package:flutter/material.dart';
import 'package:watchie/const.dart';
import 'package:watchie/data/notifiers.dart';
import 'package:watchie/widgets/list_card.dart';

class MediaListPage extends StatefulWidget {
  final List<Media> list;
  final String listType;
  const MediaListPage({super.key, required this.list, required this.listType});

  @override
  State<MediaListPage> createState() => _MediaListPageState();
}

class _MediaListPageState extends State<MediaListPage> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: watched,
      builder: (context, value, child) {
        return Scaffold(
          appBar: AppBar(title: Text(widget.listType)),
          body: ListView.builder(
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
