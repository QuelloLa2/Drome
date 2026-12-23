import 'package:cached_network_image/cached_network_image.dart';
import 'package:drome/Api/Home/get_image.dart';
import 'package:drome/Api/Library/get_listplaylists.dart';
import 'package:drome/Class/playlist.dart';
import 'package:drome/Utils/decimalpart.dart';
import 'package:drome/Utils/get_uri.dart';
import 'package:flutter/material.dart';

class LibraryView extends StatefulWidget {
  const new({super.key});

  @override
  State<LibraryView> createState() => _LibraryViewState();
}

class _LibraryViewState extends State<LibraryView> {
  List<String>? listImages;
  List<Playlist>? listPlaylists;

  int sizeImage = 70;

  @override
  void initState() {
    init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 20,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Playlist", style: TextStyle(fontSize: 26)),
        SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          scrollDirection: Axis.vertical,
          child: Column(
            spacing: 15,
            children: List.generate(
              listPlaylists == null ? 0 : listPlaylists!.length,
              (index) => _createTile(index),
            ),
          ),
        ),
      ],
    );
  }

  Widget _createTile(int index) {
    int songs = listPlaylists![index].songsCount;
    int hours = (listPlaylists![index].duration / 3600).toInt();
    int minutes = (getDecimalPart((listPlaylists![index].duration / 3600)) * 60).round();

    return GestureDetector(
      child: Container(
        decoration: BoxDecoration(
          border: Border.symmetric(horizontal: BorderSide(color: Color(0x44999999), width: 0.7)),
        ),
        height: 70,
        child: Row(
          spacing: 15,
          children: [
            listImages == null
                ? Padding(
                    padding: EdgeInsetsGeometry.all(14),
                    child: Icon(Icons.broken_image_sharp, size: 50),
                  )
                : CachedNetworkImage(
                    imageUrl: listImages![index],
                    progressIndicatorBuilder: (context, url, downloadProgress) => Padding(
                      padding: EdgeInsetsGeometry.all(32),
                      child: CircularProgressIndicator(value: downloadProgress.progress),
                    ),
                  ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text(listPlaylists![index].namePlaylist, style: TextStyle(fontSize: 18)),
                  Row(
                    children: [
                      SizedBox(width: 90, child: Text("$songs Songs")),
                      SizedBox(child: Text("$hours h $minutes min")),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void init() async {
    final (listplaylists, success) = await getPLaylists();

    if (success) {
      listImages = [];
      listPlaylists = listplaylists;
      for (Playlist item in listplaylists!) {
        listImages!.add(getImage(item.coverArt, sizeImage, await getUser()));
      }
    }
    if (!mounted) return;
    setState(() {});
  }
}
