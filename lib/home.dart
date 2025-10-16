import 'package:flutter/material.dart';
import 'package:luxury_rides/manual_booking.dart';
import 'package:luxury_rides/my_booking.dart';
import 'package:luxury_rides/performance.dart';
import 'package:luxury_rides/profile.dart';

class HomePage
    extends
        StatefulWidget {
  const HomePage({
    super.key,
  });

  @override
  State<
    HomePage
  >
  createState() =>
      _HomePageState();
}

class _HomePageState
    extends
        State<
          HomePage
        > {
  int
  _selectedIndex =
      0;

  final List<
    Widget
  >
  pages = [
    const MybookingPage(),
    const ManualBookingPage(),
    const PerformancePage(),
    const ProfileScreen(),
  ];

  @override
  Widget
  build(
    BuildContext
    context,
  ) {
    return Scaffold(
      body: SafeArea(
        child: pages[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap:
            (
              index,
            ) {
              setState(
                () {
                  _selectedIndex = index;
                },
              );
            },
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/mybooking.png',
              color:
                  _selectedIndex ==
                      0
                  ? Color(
                      0xFFD3A242,
                    )
                  : Colors.white,
              height: 24,
              width: 24,
            ),

            label: 'My Booking',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/manual.png',

              color:
                  _selectedIndex ==
                      1
                  ? Color(
                      0xFFD3A242,
                    )
                  : Colors.white,
              height: 24,
              width: 24,
            ),
            label: 'Manual',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/performance.png',

              color:
                  _selectedIndex ==
                      2
                  ? Color(
                      0xFFD3A242,
                    )
                  : Colors.white,
              height: 24,
              width: 24,
            ),
            label: 'Performance',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/profile.png',

              color:
                  _selectedIndex ==
                      3
                  ? Color(
                      0xFFD3A242,
                    )
                  : Colors.white,
              height: 24,
              width: 24,
            ),
            label: 'Profile',
          ),
        ],
        backgroundColor: Colors.black,
        selectedItemColor: const Color(
          0xFFD3A242,
        ),
        unselectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
