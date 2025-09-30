import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:settings_assignment/screens/settings_screen.dart';

class NavBarScreen extends StatefulWidget {
  final bool isDarkTheme;
  final ValueChanged<bool> onThemeChanged;

  const NavBarScreen({
    super.key,
    required this.isDarkTheme,
    required this.onThemeChanged,
  });

  @override
  State<NavBarScreen> createState() => _NavBarScreenState();
}

class _NavBarScreenState extends State<NavBarScreen> {
  int _currentIndex = 0;

  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const Center(child: Text("Home Screen", style: TextStyle(fontSize: 22))),
      const Center(
        child: Text("Contacts Screen", style: TextStyle(fontSize: 22)),
      ),
      const Center(child: Text("Chats Screen", style: TextStyle(fontSize: 22))),
      SettingsScreen(
        isDarkTheme: widget.isDarkTheme,
        onThemeChanged: widget.onThemeChanged,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "nav_home".tr(),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contacts),
            label: "nav_contacts".tr(),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: "nav_chats".tr(),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "nav_settings".tr(),
          ),
        ],
      ),
    );
  }
}
