import 'package:material_ui/material_ui.dart';

class TopLibrary extends StatelessWidget {
  const TopLibrary({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [Text("Your Library", style: TextStyle(fontSize: 32))],
    );
  }
}
