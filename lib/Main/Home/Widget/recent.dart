import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:drome/Api/RecentSongs/getcoverid.dart';
import 'package:drome/Api/RecentSongs/getimage.dart';
import 'package:drome/Utils/storage.dart' as storage;

class HomeGrid extends StatefulWidget {
  const HomeGrid({super.key, required this.title, required this.parameter});

  final String title;
  final String parameter;

  @override
  State<HomeGrid> createState() => _HomeGridState();
}

class _HomeGridState extends State<HomeGrid> {
  late List<String> listImages;
  late List<String> listName;
  late List<String> listArtist;
  final double imageSize = 110;

  @override
  void initState() {
    listImages = [];
    listName = [];
    listArtist = [];
    getImages(widget.parameter);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.title, style: TextStyle(fontSize: 24)),
        SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: 15,
            children: List.generate(listImages.length, (index) => _createCard(index)),
          ),
        ),
      ],
    );
  }

  Widget _createCard(int index) {
    return SizedBox(
      width: 130,
      child: Column(
        children: [
          CachedNetworkImage(
            imageUrl: listImages[index],
            progressIndicatorBuilder: (context, url, downloadProgress) => Padding(
              padding: EdgeInsetsGeometry.all(32),
              child: CircularProgressIndicator(value: downloadProgress.progress),
            ),
          ),
          SizedBox(height: 5),
          Text(
            listName[index],
            maxLines: 1,
            style: TextStyle(fontSize: 16),
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            listArtist[index],
            maxLines: 1,
            style: TextStyle(fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  void getImages(String parameter) async {
    final result = await Future.wait([
      storage.getServer(),
      storage.getUsername(),
      storage.getPassword(),
      storage.getSalt(),
    ]);

    Map<String, String?> listUser = {
      "Server": result[0],
      "Username": result[1],
      "Password": result[2],
      "Salt": result[3],
    };

    final (idCover, names, artist) = await getCoverId(listUser, parameter);
    for (var i = 0; i < idCover.length; i++) {
      listImages.add(getImage(idCover[i], imageSize.toInt(), listUser));
      listName.add(names[i]);
      listArtist.add(artist[i]);
    }
    if (!mounted) return;
    setState(() {});
  }
}
