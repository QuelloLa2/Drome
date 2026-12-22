import 'dart:convert';
import 'dart:io';

import 'package:drome/Utils/get_uri.dart';
import 'package:http/http.dart' as http;

Future<(List<String>, List<String>, List<String>, bool)> getCoverId(
  String parameter,
  int size,
) async {
  List<String> listIdCover = [];
  List<String> listName = [];
  List<String> listArtist = [];

  try {
    final response = await http.get(await getUriAlbumList2(parameter, size));

    if (response.statusCode == 200 || response.statusCode == 201) {
      var data = jsonDecode(response.body) as Map<String, dynamic>;
      var album = data['subsonic-response']?['albumList2']?['album'] as List<dynamic>?;

      if (album != null) {
        for (var item in album) {
          listIdCover.add(item['coverArt']);
          listName.add(item["name"]);
          listArtist.add(item["artist"]);
        }
      }
    }
    return (listIdCover, listName, listArtist, true);
  } on SocketException {
    return (listIdCover, listName, listArtist, false);
  }
}
