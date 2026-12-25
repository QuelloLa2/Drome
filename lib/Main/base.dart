import 'package:material_ui/material_ui.dart';

import 'package:drome/BottomBar/bottombar.dart';

import 'package:drome/Main/Home/base.dart';
import 'package:drome/Main/Library/base.dart';
import 'package:drome/Main/Search/base.dart';

class BaseMain extends StatefulWidget {
  const BaseMain({super.key});

  @override
  State<BaseMain> createState() => _BaseMainState();
}

class _BaseMainState extends State<BaseMain> {
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentPage, children: [BaseHome(), BaseLibrary(), BaseSearch()]),
      bottomNavigationBar: Bottombar(changePage: _changePage, currentPage: currentPage),
    );
  }

  void _changePage(int indexPage) {
    setState(() {
      currentPage = indexPage;
    });
  }
}
