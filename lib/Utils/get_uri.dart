import "package:drome/Utils/storage.dart";

Future<Map<String, String?>> getUser() async {
  final result = await Future.wait([getServer(), getUsername(), getPassword(), getSalt()]);

  return {"Server": result[0], "Username": result[1], "Password": result[2], "Salt": result[3]};
}

Future<Uri> getUriSearch3(int artistCount, int albumCount, int songCount) async {
  Map<String, String?> listUser = await getUser();
  final url = listUser["Server"];

  final uri = Uri.parse(url!);

  return Uri(
    scheme: uri.scheme,
    host: uri.host,
    path: "rest/search3",
    port: uri.port,
    queryParameters: {
      'f': 'json',
      'v': '1.16.1',
      'c': 'Drome',
      'u': '${listUser["Username"]}',
      't': '${listUser["Password"]}',
      's': '${listUser["Salt"]}',
      'artistCount': '$artistCount',
      'albumCount': '$albumCount',
      'songCount': '$songCount',
    },
  );
}

Future<Uri> getUriAlbumList2(String parameter, int size) async {
  Map<String, String?> listUser = await getUser();

  final url = listUser["Server"];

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
      'size': '$size',
      'type': parameter,
    },
  );
}

Future<Uri> getUriArtist(String id) async {
  Map<String, String?> listUser = await getUser();

  final url = listUser["Server"];

  final uri = Uri.parse(url!);

  return Uri(
    scheme: uri.scheme,
    host: uri.host,
    path: "rest/getArtist",
    port: uri.port,
    queryParameters: {
      'f': 'json',
      'v': '1.16.1',
      'c': 'Drome',
      'u': '${listUser["Username"]}',
      't': '${listUser["Password"]}',
      's': '${listUser["Salt"]}',
      'id': id,
    },
  );
}

Future<Uri> getUriPlaylists() async {
  Map<String, String?> listUser = await getUser();

  final uri = Uri.parse(listUser["Server"]!);

  return Uri(
    scheme: uri.scheme,
    host: uri.host,
    path: "rest/getPlaylists",
    port: uri.port,
    queryParameters: {
      'f': 'json',
      'v': '1.16.1',
      'c': 'Drome',
      'u': '${listUser["Username"]}',
      't': '${listUser["Password"]}',
      's': '${listUser["Salt"]}',
    },
  );
}
