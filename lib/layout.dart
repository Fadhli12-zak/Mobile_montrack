import "package:flutter/material.dart";
import "package:shopivia/screens/budgeting.dart";
import "package:shopivia/screens/goals.dart";
import "package:shopivia/screens/home.dart";
import 'package:shopivia/screens/profile.dart';

class Layout extends StatefulWidget {
  const Layout({super.key});
  @override
  State<Layout> createState() {
    return _LayoutState();
  }
}

@override
class _LayoutState extends State<Layout> {
  int _selectedItem = 0;

  static const List<Widget> _screenOption = <Widget>[
    HomeScreeen(),
    Budgeting(),
    Goals(),
    Profile()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: _screenOption.elementAt(_selectedItem),
        bottomNavigationBar: _customBottomNavbar());
  }

  Widget _customBottomNavbar() {
    return Container(
      height: 90,
      padding: const EdgeInsets.only(top: 12, bottom: 20),
      decoration: BoxDecoration(
          color: const Color.fromARGB(255, 255, 255, 255),
          border:
              Border(top: BorderSide(color: Colors.grey.shade300, width: 1))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _bottomNavbarItem(labelText: "Home", index: 0, icon: Icons.home),
          _bottomNavbarItem(
              labelText: "Budgeting", index: 1, icon: Icons.gps_fixed_sharp),
          _bottomNavbarItem(
              labelText: "Goals", index: 2, icon: Icons.flag_outlined),
          _bottomNavbarItem(
              labelText: "profile", index: 3, icon: Icons.person_3_outlined)
        ],
      ),
    );
  }

  Widget _bottomNavbarItem({
    required String labelText,
    required int index,
    required IconData icon,
  }) {
    bool isSelected = _selectedItem == index;
    Color activeColor = const Color(0xFF3077E3);
    Color unactiveColor = const Color(0xFF585858);
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedItem = index;
        });
      },
      child: Column(
        children: [
          Icon(
            icon,
            color: isSelected ? activeColor : unactiveColor,
            size: 27,
          ),
          const SizedBox(height: 3),
          Container(
            padding: const EdgeInsets.fromLTRB(5, 2, 5, 2),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: isSelected
                    ? const Color(0xFFCCE1FF)
                    : const Color(0xFFFFFFFF)),
            child: Text(
              labelText,
              style: TextStyle(
                  color: isSelected
                      ? const Color(0xFF3077E3)
                      : const Color(0xFF585858),
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500),
            ),
          )
        ],
      ),
    );
  }
}
