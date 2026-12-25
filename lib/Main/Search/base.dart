import 'package:drome/Main/Search/Widget/history.dart';
import 'package:drome/Main/Search/Widget/historydata.dart';
import 'package:drome/Main/Search/Widget/searchbar.dart';
import 'package:drome/Main/Search/Widget/top.dart';
import 'package:drome/Utils/spacing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

class BaseSearch extends StatefulWidget {
  const BaseSearch({super.key});

  @override
  State<BaseSearch> createState() => _BaseSearchState();
}

class _BaseSearchState extends State<BaseSearch> {
  late final ValueNotifier<bool> _updateHistory;
  List<String> historyList = [];

  @override
  void initState() {
    _updateHistory = ValueNotifier(false);
    init();
    super.initState();
  }

  @override
  void dispose() {
    _updateHistory.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Column(
        children: [
          dosomespace(16, context),
          TopSearch(),
          dosomespace(30, context),
          MusicSearch(historyList: historyList, updateHistory: _updateHistory),
          dosomespace(30, context),
          HistoryList(updateHistory: _updateHistory),
        ],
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
