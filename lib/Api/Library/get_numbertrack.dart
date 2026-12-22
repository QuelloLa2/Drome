import "dart:convert";
import "dart:io";

import "package:drome/Utils/get_uri.dart";
import "package:http/http.dart" as http;

Future<(int?, int?, double?, bool)> getNumberTrack() async {
  try {
    final response = await http.get(await getUriSearch3(0, 5000, 5000));

    if (response.statusCode == 200 || response.statusCode == 201) {
      var data = jsonDecode(response.body) as Map<String, dynamic>;
      final songs = data['subsonic-response']?['searchResult3']?['song'] as List<dynamic>? ?? [];
      final albums = data['subsonic-response']?['searchResult3']?['album'] as List<dynamic>? ?? [];

      double audio = 0;
      for (var item in songs) {
        audio += item['duration'] as int;
      }

      audio /= 3600;

      return (albums.length, songs.length, audio, true);
    }

    return (null, null, null, false);
  } on SocketException {
    return (null, null, null, false);
  }
}
