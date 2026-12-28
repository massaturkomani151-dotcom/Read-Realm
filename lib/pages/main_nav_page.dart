import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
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
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color selectedIconColor = isDark ? AppColors.gold : AppColors.primary;
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.onPrimary,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.size10.r),
        ),
        indicatorColor: isDark
            ? AppColors.darkBackground
            : AppColors.profileActionBackground,
        selectedIndex: selectedIndex,
        onDestinationSelected: (int newIndex) {
          setState(() {
            selectedIndex = newIndex;
          });
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: selectedIconColor),
            label: LocalsKeys.navigationHome.tr(),
          ),

          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag, color: selectedIconColor),
            label: LocalsKeys.navigationMyRequest.tr(),
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite, color: selectedIconColor),
            label: LocalsKeys.navigationFavorites.tr(),
          ),
          NavigationDestination(
            icon: Icon(Icons.person_2_outlined),
            selectedIcon: Icon(Icons.person, color: selectedIconColor),
            label: LocalsKeys.navigationProfile.tr(),
          ),
        ],
      ),
      body: pages[selectedIndex],
    );
  }
}
