import 'package:flutter/material.dart';

import '../favorites/favorites_screen.dart';
import '../home/home_screen.dart';
import '../profile/profile_screen.dart';
import '../projects/projects_screen.dart';
import '../settings/settings_screen.dart';

class BottomNavigationScreen extends StatefulWidget {
  const BottomNavigationScreen({super.key});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),

    ProjectsScreen(),

    FavoritesScreen(),

    ProfileScreen(),

    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),

        child: screens[currentIndex],
      ),

      bottomNavigationBar: NavigationBar(
        height: 72,

        selectedIndex: currentIndex,

        labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,

        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),

            selectedIcon: Icon(Icons.home),

            label: "Home",
          ),

          NavigationDestination(
            icon: Icon(Icons.folder_outlined),

            selectedIcon: Icon(Icons.folder),

            label: "Projects",
          ),

          NavigationDestination(
            icon: Icon(Icons.favorite_border),

            selectedIcon: Icon(Icons.favorite),

            label: "Favorites",
          ),

          NavigationDestination(
            icon: Icon(Icons.person_outline),

            selectedIcon: Icon(Icons.person),

            label: "Profile",
          ),

          NavigationDestination(
            icon: Icon(Icons.settings_outlined),

            selectedIcon: Icon(Icons.settings),

            label: "Settings",
          ),
        ],
      ),
    );
  }
}
