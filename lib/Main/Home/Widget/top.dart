import 'package:material_ui/material_ui.dart';

class TopHome extends StatelessWidget {
  const TopHome({super.key});

  @override
  Widget build(BuildContext context) {
    String textDate = "";
    final int hour = DateTime.now().hour;

    if (hour >= 23 || hour < 5) {
      textDate = "Good Night";
    } else if (hour < 14) {
      textDate = "Good Morning";
    } else if (hour < 17) {
      textDate = "Good Afternoon";
    } else {
      textDate = "Good Evening";
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(textDate, style: TextStyle(fontSize: 32)),
        Expanded(child: SizedBox()),
        IconButton(onPressed: () {}, icon: Icon(Icons.settings_sharp)),
      ],
    );
  }
}
