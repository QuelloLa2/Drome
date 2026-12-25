import 'package:drome/Api/Home/get_image.dart';
import 'package:drome/Api/Library/get_listplaylists.dart';
import 'package:drome/Class/playlist.dart';
import 'package:drome/Main/Library/Widget/tile.dart';
import 'package:drome/Utils/get_uri.dart';
import 'package:material_ui/material_ui.dart';

class LibraryView extends StatefulWidget {
  const LibraryView({super.key});

  @override
  State<LibraryView> createState() => _LibraryViewState();
}

class _LibraryViewState extends State<LibraryView> {
  List<String>? listImages;
  List<Playlist>? listPlaylists;

  int sizeImage = 90;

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
    Playlist playlist = listPlaylists![index];

    int songs = playlist.songsCount;
    final int hours = playlist.duration ~/ 3600;
    final int minutes = (playlist.duration % 3600) ~/ 60;

    return PlaylistTile(
      sizeImage: sizeImage,
      playlist: listPlaylists![index],
      image: listImages![index],
      listDetails: [songs, hours, minutes],
    );
  }

  void init() async {
    final (listplaylists, success) = await getPLaylists();

    if (success) {
      final user = await getUser();
      listImages = [];
      listPlaylists = listplaylists;
      for (Playlist item in listplaylists!) {
        listImages!.add(getImage(item.coverArt, sizeImage, user));
      }
    }
    if (!mounted) return;
    setState(() {});
  }
}
