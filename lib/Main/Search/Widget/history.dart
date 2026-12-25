import 'package:drome/Main/Search/Widget/historydata.dart';
import 'package:material_ui/material_ui.dart';

class HistoryList extends StatefulWidget {
  const HistoryList({super.key, required this.updateHistory});

  final ValueNotifier<bool> updateHistory;

  @override
  State<HistoryList> createState() => _HistoryListState();
}

class _HistoryListState extends State<HistoryList> {
  List<String> historyList = [];

  @override
  void initState() {
    init();
    widget.updateHistory.addListener(init);
    super.initState();
  }

  @override
  void dispose() {
    widget.updateHistory.removeListener(init);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: List.generate(
              historyList.length,
              (index) => _createTile(historyList[historyList.length - 1 - index]),
            ),
          ),
        ),
      ],
    );
  }

  Widget _createTile(String text) {
    return Container(
      height: 70,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.symmetric(horizontal: BorderSide(color: Color(0x44999999), width: 0.7)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            Text(text, style: TextStyle(fontSize: 22)),
            Expanded(child: SizedBox()),
            IconButton(onPressed: () {}, icon: Icon(Icons.close_sharp)),
          ],
        ),
      ),
    );
  }

  void init() async {
    final data = await readData();
    if (!mounted) return;
    setState(() {
      historyList = data ?? [];
    });
  }
}
