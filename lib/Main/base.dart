import 'package:drome/Main/Home/base.dart';
import 'package:drome/Main/Library/base.dart';
import 'package:drome/BottomBar/bottombar.dart';
import 'package:flutter/material.dart';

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
      body: IndexedStack(
        index: currentPage,
        children: [
          BaseHome(),
          BaseLibrary(),
          Center(child: Text('Search Screen')),
        ],
      ),
      bottomNavigationBar: Bottombar(changePage: _changePage, currentPage: currentPage),
    );
  }

  void _changePage(int indexPage) {
    setState(() {
      currentPage = indexPage;
    });
  }
}
