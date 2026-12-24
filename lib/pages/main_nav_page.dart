import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/pages/borrow_request_page.dart';
import 'package:library_system/pages/favorites_page.dart';
import 'package:library_system/pages/home_page.dart';
import 'package:library_system/pages/profile_page.dart';

class MainNavBarPage extends StatefulWidget {
  const MainNavBarPage({super.key});

  @override
  State<MainNavBarPage> createState() => _MainNavBarPageState();
}

class _MainNavBarPageState extends State<MainNavBarPage> {
  int selectedIndex = 0;

  List<Widget> pages = [
    const HomePage(),
    const BorrowRequestPage(),
    const FavoritesPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFEBE7DD),
        selectedIndex: selectedIndex,
        onDestinationSelected: (int newIndex) {
          setState(() {
            selectedIndex = newIndex;
          });
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: Color(0xFF141E2B)),
            label: 'navigation.home'.tr(),
          ),

          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag, color: Color(0xFF141E2B)),
            label: 'navigation.my_request'.tr(),
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite, color: Color(0xFF141E2B)),
            label: 'navigation.favorites'.tr(),
          ),
          NavigationDestination(
            icon: Icon(Icons.person_2_outlined),
            selectedIcon: Icon(Icons.person, color: Color(0xFF141E2B)),
            label: 'navigation.profile'.tr(),
          ),
        ],
      ),
      body: pages[selectedIndex],
    );
  }
}
