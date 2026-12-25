import 'package:cached_network_image/cached_network_image.dart';
import 'package:drome/Class/playlist.dart';
import 'package:material_ui/material_ui.dart';

class PlaylistTile extends StatefulWidget {
  const PlaylistTile({
    super.key,
    required this.image,
    required this.playlist,
    required this.sizeImage,
    required this.listDetails,
  });

  final String? image;
  final Playlist playlist;
  final int sizeImage;
  final List<int> listDetails;

  @override
  State<PlaylistTile> createState() => _PlaylistTileState();
}

class _PlaylistTileState extends State<PlaylistTile> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragEnd: (details) => _slideGesture(details),
      child: Container(
        decoration: BoxDecoration(
          border: Border.symmetric(horizontal: BorderSide(color: Color(0x44999999), width: 0.7)),
        ),
        height: widget.sizeImage.toDouble(),
        child: Row(
          spacing: 15,
          children: [
            widget.image == null
                ? Padding(
                    padding: EdgeInsetsGeometry.all(14),
                    child: Icon(Icons.broken_image_sharp, size: 50),
                  )
                : CachedNetworkImage(
                    imageUrl: widget.image!,
                    progressIndicatorBuilder: (context, url, downloadProgress) => Padding(
                      padding: EdgeInsetsGeometry.all(32),
                      child: CircularProgressIndicator(value: downloadProgress.progress),
                    ),
                  ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text(widget.playlist.namePlaylist, style: TextStyle(fontSize: 18)),
                  Row(
                    children: [
                      SizedBox(width: 90, child: Text("${widget.listDetails[0]} Songs")),
                      SizedBox(
                        child: Text("${widget.listDetails[1]}h ${widget.listDetails[2]} min"),
                      ),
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

  void _slideGesture(DragEndDetails detalis) {
    print(detalis);
  }
}
