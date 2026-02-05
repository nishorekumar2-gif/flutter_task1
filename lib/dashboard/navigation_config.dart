import 'package:flutter/material.dart';
import 'package:flutter_task1/dashboard/employee_list_screen.dart';
import 'package:flutter_task1/login/login_screen.dart';
import 'package:flutter_task1/profile/profile.dart';

/// Open/Closed: add new tabs by extending this config (e.g. new list),
/// without modifying [HomeScreen] logic.
/// Single Responsibility: defines navigation structure only.
abstract final class NavigationConfig {
  static const int initialPageIndex = 0;

  static List<Widget> get pages => const [
        EmployeeListScreen(),
        LoginPage(),
        ProfileScreen(),
      ];

  static List<BottomNavigationBarItem> get bottomNavItems => const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(
            icon: Icon(Icons.verified_user), label: 'User'),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
      ];
}
