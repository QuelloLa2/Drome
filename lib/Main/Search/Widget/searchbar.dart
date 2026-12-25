import 'package:drome/Main/Search/Widget/historydata.dart';
import 'package:material_ui/material_ui.dart';

class MusicSearch extends StatefulWidget {
  const MusicSearch({super.key, required this.historyList, required this.updateHistory});

  final List<String> historyList;
  final ValueNotifier<bool> updateHistory;

  @override
  State<MusicSearch> createState() => _MusicSearchState();
}

class _MusicSearchState extends State<MusicSearch> {
  late TextEditingController textEditingController;

  @override
  void initState() {
    textEditingController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextField(
        onEditingComplete: loadHistory,
        controller: textEditingController,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderSide: BorderSide(width: 1.5),
            borderRadius: BorderRadius.all(Radius.circular(1)),
          ),
          labelText: "Search your Music/Artist/Album",
          labelStyle: TextStyle(color: Color(0xFF505050)),
        ),
      ),
    );
  }

  void loadHistory() async {
    String search = textEditingController.text;
    List<String> history = widget.historyList;
    ValueNotifier updateHistory = widget.updateHistory;
    if (search.compareTo("") != 0 && !history.contains(search)) {
      history.add(search);
      saveData(history);
      updateHistory.value = !updateHistory.value;
    }
  }
}
