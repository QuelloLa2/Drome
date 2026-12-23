import 'dart:convert';
import 'dart:io';

import 'package:drome/Utils/get_uri.dart';
import 'package:http/http.dart' as http;

import 'package:drome/Class/playlist.dart';

Future<(List<Playlist>?, bool)> getPLaylists() async {
  try {
    final response = await http.get(await getUriPlaylists());

    if (response.statusCode == 200 || response.statusCode == 201) {
      List<Playlist> listPlaylists = [];

      var data = jsonDecode(response.body) as Map<String, dynamic>;
      final playlists = data['subsonic-response']?['playlists']?['playlist'] as List<dynamic>?;

      if (playlists != null) {
        for (var playlist in playlists) {
          listPlaylists.add(
            Playlist(
              idPlaylist: playlist['id'],
              namePlaylist: playlist['name'],
              songsCount: playlist['songCount'],
              duration: playlist['duration'],
              coverArt: playlist['coverArt'] ?? '',
            ),
          );
        }
      }
      return (listPlaylists, true);
    }
    return (null, false);
  } on SocketException {
    return (null, false);
  }
}
