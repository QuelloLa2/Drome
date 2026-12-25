import 'package:material_ui/material_ui.dart';

class Bottombar extends StatelessWidget {
  const Bottombar({super.key, required this.changePage, required this.currentPage});

  final ValueChanged<int> changePage;
  final int currentPage;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      overlayColor: WidgetStatePropertyAll(Colors.transparent),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final isSelected = states.contains(WidgetState.selected);
        final baseStyle = Theme.of(context).textTheme.labelMedium ?? const TextStyle();

        return baseStyle.copyWith(
          overflow: TextOverflow.ellipsis,
          color: isSelected ? Color(0xFFF0F0F0) : Color(0xFF959595),
        );
      }),
      indicatorColor: Colors.transparent,
      selectedIndex: currentPage,
      onDestinationSelected: changePage,
      destinations: [
        _barItem(Icons.home_sharp, "Home"),
        _barItem(Icons.library_books_sharp, "Library"),
        _barItem(Icons.search_sharp, "Search"),
      ],
    );
  }

  NavigationDestination _barItem(IconData icon, String label) {
    return NavigationDestination(
      icon: Icon(icon),
      label: label,
      selectedIcon: Container(
        height: 36,
        width: 36,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(3)),
          color: Color(0x50005A5A),
        ),
        child: Icon(icon),
      ),
    );
  }
}
