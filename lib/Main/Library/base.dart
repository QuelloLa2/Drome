import 'package:drome/Main/Library/Widget/library.dart';
import 'package:drome/Main/Library/Widget/statistic.dart';
import 'package:drome/Main/Library/Widget/top.dart';
import 'package:drome/Utils/spacing.dart';
import 'package:flutter/widgets.dart';

class BaseLibrary extends StatefulWidget {
  const BaseLibrary({super.key});

  @override
  State<BaseLibrary> createState() => _BaseLibraryState();
}

class _BaseLibraryState extends State<BaseLibrary> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(vertical: 8, horizontal: 16),
        child: Column(
          children: [
            dosomespace(16, context),
            TopLibrary(),
            dosomespace(35, context),
            StatisticBox(),
            dosomespace(30, context),
            LibraryView(),
          ],
        ),
      ),
    );
  }
}
