import 'package:cached_network_image/cached_network_image.dart';
import 'package:drome/Utils/get_uri.dart';
import 'package:material_ui/material_ui.dart';
import 'package:drome/Api/Home/get_image.dart';

class HomeGrid extends StatefulWidget {
  const HomeGrid({
    super.key,
    required this.title,
    this.parameter,
    required this.function,
    required this.items,
  });

  final String title;
  final String? parameter;
  final Function function;
  final int items;

  @override
  State<HomeGrid> createState() => _HomeGridState();
}

class _HomeGridState extends State<HomeGrid> {
  List<String>? listImages;
  List<String>? listName;
  List<String>? listMore;
  final double imageSize = 110;

  @override
  void initState() {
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
            children: List.generate(
              listImages == null ? widget.items : listImages!.length,
              (index) => _createCard(index),
            ),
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
          SizedBox(height: 5),

          listName == null ? _getText("No connection", 16) : _getText(listName![index], 16),

          listMore == null ? _getText("", 14) : _getText(listMore![index], 14),
        ],
      ),
    );
  }

  Text _getText(String text, double size) {
    return Text(
      text,
      maxLines: 1,
      style: TextStyle(fontSize: size),
      overflow: TextOverflow.ellipsis,
    );
  }

  void getImages() async {
    final (idCover, names, artist, success) = await widget.function(widget.parameter, widget.items);
    if (success) {
      listImages = [];
      listName = [];
      listMore = [];

      for (var i = 0; i < idCover.length; i++) {
        listImages!.add(getImage(idCover[i], imageSize.toInt(), await getUser()));
        listName!.add(names[i]);
        listMore!.add(artist[i]);
      }
    }
    if (!mounted) return;
    setState(() {});
  }
}
