import 'package:flutter/material.dart';

import '../helpers/colors.dart';

// Bottom navigation from the design.
// Student: Home, Browse, Bookings, Profile
// Manager: Home, Hostel, Rooms, Bookings, Profile
class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final bool manager;

  const AppBottomNav({super.key, this.currentIndex = 0, this.manager = false});

  @override
  Widget build(BuildContext context) {
    final routes = manager
        ? ['/manager_dashboard', '/hostel_profile', '/room_management',
           '/booking_management', '/manager_profile']
        : ['/student_dashboard', '/hostel_list', '/my_bookings',
           '/student_profile'];
    final items = manager
        ? const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.apartment), label: 'Hostel'),
            BottomNavigationBarItem(icon: Icon(Icons.bed), label: 'Rooms'),
            BottomNavigationBarItem(icon: Icon(Icons.book_online), label: 'Bookings'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ]
        : const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Browse'),
            BottomNavigationBarItem(icon: Icon(Icons.book_online), label: 'Bookings'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ];

    return BottomNavigationBar(
      currentIndex: currentIndex,
      selectedItemColor: Primary,
      unselectedItemColor: Gray,
      type: BottomNavigationBarType.fixed,
      items: items,
      onTap: (index) {
        if (index != currentIndex) {
          Navigator.pushReplacementNamed(context, routes[index]);
        }
      },
    );
  }
}
