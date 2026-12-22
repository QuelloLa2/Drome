import 'dart:convert';
import 'dart:io';

import 'package:drome/Utils/get_uri.dart';
import 'package:http/http.dart' as http;

Future<(List<String>, List<String>, List<String>, bool)> getArtistId(Null none, int size) async {
  final (mapArtistId, success) = await getMostListenArtists();

  List<String> listArtistId = [], listName = [], listPlayCout = [];
  if (success) {
    Map<String, String> mapArtist = {for (final item in mapArtistId.keys) ...item};

    listArtistId = Map.fromEntries(mapArtist.entries.take(size)).entries
        .map((item) => item.value)
        .toList();

    listName = Map.fromEntries(mapArtist.entries.take(size)).entries
        .map((item) => item.key)
        .toList();

    listPlayCout = Map.fromEntries(mapArtistId.entries.take(size)).entries
        .map((item) => "${item.value.toString()} times")
        .toList();

    return (listArtistId, listName, listPlayCout, success);
  } else {
    return (listArtistId, listName, listPlayCout, success);
  }
}

Future<(Map<Map<String, String>, int>, bool)> getMostListenArtists() async {
  Map<Map<String, String>, int> mapArtist = {};

  try {
    final response = await http.get(await getUriSearch3(0, 0, 5000));

    if (response.statusCode == 200 || response.statusCode == 201) {
      var data = jsonDecode(response.body) as Map<String, dynamic>;
      var album = data['subsonic-response']?['searchResult3']?['song'] as List<dynamic>?;

      if (album != null) {
        for (var item in album) {
          var artists = item['artists'][0];

          String artistId = artists['id'];
          String artistName = artists['name'];
          int duration = item['playCount'] ?? 0;
          if (!mapArtist.containsKey({artistName: artistId})) {
            mapArtist.addAll({
              {artistName: artistId}: duration,
            });
          } else {
            mapArtist.update({artistName: artistId}, (value) => value + duration);
          }
        }
      }

      mapArtist = Map.fromEntries(
        mapArtist.entries.toList()..sort((first, second) => second.value.compareTo(first.value)),
      );
    }

    return (mapArtist, true);
  } on SocketException {
    return (mapArtist, false);
  }
}
