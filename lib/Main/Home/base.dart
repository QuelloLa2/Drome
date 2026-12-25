import 'package:drome/Api/Home/get_coverid.dart';
import 'package:drome/Api/Home/get_mostlistenartists.dart';
import 'package:drome/Main/Home/Widget/homegrid.dart';
import 'package:drome/Main/Home/Widget/top.dart';
import 'package:drome/Main/Home/Widget/topbutton.dart';
import 'package:drome/Utils/spacing.dart';
import 'package:material_ui/material_ui.dart';

class BaseHome extends StatefulWidget {
  const BaseHome({super.key});

  @override
  State<BaseHome> createState() => _BaseHomeState();
}

class _BaseHomeState extends State<BaseHome> {
  int items = 15;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        await Future.delayed(const Duration(seconds: 1));
        setState(() {});
      },
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              dosomespace(21, context),
              TopHome(),
              dosomespace(45, context),
              TopButton(),
              dosomespace(27, context),
              HomeGrid(
                title: "Back to Listen",
                parameter: "recent",
                function: getCoverId,
                items: items,
              ),
              dosomespace(27, context),
              HomeGrid(
                title: "Recently Added",
                parameter: "newest",
                function: getCoverId,
                items: items,
              ),
              dosomespace(27, context),
              HomeGrid(title: "Most Listen Artist", function: getArtistId, items: items),
            ],
          ),
        ),
      ),
    );
  }
}
