import 'dart:convert';
import 'dart:io';

import 'package:drome/Utils/get_uri.dart';
import 'package:http/http.dart' as http;

import 'package:drome/Class/song.dart';

Future<(List<Song>?, bool)> getSong() async {
  try {
    final response = await http.get(await getUriSearch3(0, 0, 40));
    List<Song> listSongs = [];

    if (response.statusCode == 200 || response.statusCode == 201) {
      var data = jsonDecode(response.body) as Map<String, dynamic>;
      var songs = data['subsonic-response']?['searchResult3']?['song'] as List<dynamic>?;

      if (songs != null) {
        for (var song in songs) {
          listSongs.add(
            Song(
              artist: song['artist'],
              idArtist: song['artistId'],
              genre: song['genre'] ?? "Alternative",
              nameAlbum: song['album'],
              idAlbum: song['albumId'],
              nameSong: song['title'],
              idSong: song['id'],
              trackCount: song['track'],
              duration: song['duration'],
              contentType: song['contentType'],
              bitRate: song['bitRate'],
              size: song['size'],
              playCount: song['playCount'],
              path: song['path'],
            ),
          );
        }
      }
    }
    return (listSongs, true);
  } on SocketException {
    return (null, false);
  }
}
