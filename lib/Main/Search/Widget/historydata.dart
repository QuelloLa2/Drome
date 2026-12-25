import 'package:shared_preferences/shared_preferences.dart';

late final SharedPreferences storage;

Future<void> setupData() async {
  storage = await SharedPreferences.getInstance();
}

Future<List<String>?> readData() async {
  return storage.getStringList('history');
}

void saveData(List<String> history) async {
  storage.setStringList('history', history);
}
