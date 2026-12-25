import 'package:material_ui/material_ui.dart';

class TopSearch extends StatelessWidget {
  const TopSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [Text("Search your music", style: TextStyle(fontSize: 32))],
    );
  }
}
