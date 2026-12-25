import 'package:drome/Api/Library/get_numbertrack.dart';
import 'package:flutter/widgets.dart';

class StatisticBox extends StatefulWidget {
  const StatisticBox({super.key});

  @override
  State<StatisticBox> createState() => _StatisticBoxState();
}

class _StatisticBoxState extends State<StatisticBox> {
  int? countTracks;
  int? countAlbums;
  double? countAudio;

  @override
  void initState() {
    getStatistic();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          countTracks == null
              ? _statsText("--", "Album")
              : _statsText(countTracks!.toString(), "Track"),
          Expanded(child: SizedBox()),
          countAlbums == null
              ? _statsText("--", "Album")
              : _statsText(countAlbums!.toString(), "Album"),
          Expanded(child: SizedBox()),
          countAudio == null
              ? _statsText("--", "Audio")
              : _statsText("${countAudio!.toStringAsFixed(1)} h", "Audio"),
        ],
      ),
    );
  }

  Widget _statsText(String text, label) {
    return Column(
      spacing: 8,
      children: [
        Text(text, style: TextStyle(fontSize: 22)),
        Text(label, style: TextStyle(fontSize: 18)),
      ],
    );
  }

  void getStatistic() async {
    var (numberAlbums, numberTracks, numberAudio, success) = await getNumberTrack();

    if (success) {
      countAlbums = numberAlbums;
      countTracks = numberTracks;
      countAudio = numberAudio;
    }
    if (!mounted) return;
    setState(() {});
  }
}
