import 'dart:convert';

import 'package:http/http.dart' as http;

import "package:drome/Utils/storage.dart" as storage;

Future<(List<String>, List<String>, List<String>)> getCoverId(
  Map<String, String?> listUser,
  String parameter,
) async {
  final response = await http.get(await _getUri(listUser, parameter));

  List<String> listIdCover = [];
  List<String> listName = [];
  List<String> listArtist = [];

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
  return (listIdCover, listName, listArtist);
}

Future<Uri> _getUri(Map<String, String?> listUser, String parameter) async {
  final url = await storage.getServer();

  final uri = Uri.parse(url!);

  return Uri(
    scheme: uri.scheme,
    host: uri.host,
    path: "rest/getAlbumList2",
    port: uri.port,
    queryParameters: {
      'f': 'json',
      'v': '1.16.1',
      'c': 'Drome',
      'u': '${listUser["Username"]}',
      't': '${listUser["Password"]}',
      's': '${listUser["Salt"]}',
      'size': '12',
      'type': parameter,
    },
  );
}
