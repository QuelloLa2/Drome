import 'package:cached_network_image/cached_network_image.dart';
import 'package:drome/Utils/get_uri.dart';
import 'package:flutter/material.dart';
import 'package:drome/Api/HomeGrid/get_image.dart';

class HomeGrid extends StatefulWidget {
  const HomeGrid({super.key, required this.title, this.parameter, required this.function});

  final String title;
  final String? parameter;
  final Function function;

  @override
  State<HomeGrid> createState() => _HomeGridState();
}

class _HomeGridState extends State<HomeGrid> {
  late List<String> listImages;
  late List<String> listName;
  late List<String> listMore;
  final double imageSize = 110;

  @override
  void initState() {
    listImages = [];
    listName = [];
    listMore = [];
    getImages();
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
            listMore[index],
            maxLines: 1,
            style: TextStyle(fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  void getImages() async {
    final (idCover, names, artist) = await widget.function(widget.parameter, 12);
    for (var i = 0; i < idCover.length; i++) {
      listImages.add(getImage(idCover[i], imageSize.toInt(), await getUser()));
      listName.add(names[i]);
      listMore.add(artist[i]);
    }
    if (!mounted) return;
    setState(() {});
  }
}
