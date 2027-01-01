import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/services/push_notifications_service.dart';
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

  final List<Widget> pages = const [
    HomePage(),
    BorrowRequestPage(),
    FavoritesPage(),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    _initNotifications();
  }

  Future<void> _initNotifications() async {
    final pushNotificationService = PushNotificationService();
    await pushNotificationService.initialize();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBody: true,
      body: pages[selectedIndex],
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: AppSizes.size16.w,
          right: AppSizes.size16.w,
          bottom: AppSizes.size16.h,
        ),
        child: Container(
          height: AppSizes.size65.h,
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.whiteSurface,
            borderRadius: BorderRadius.circular(AppSizes.size50.r),
            border: Border.all(
              color: isDark ? AppColors.darkOutline : AppColors.cream,
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withOpacity(isDark ? 0.3 : 0.08),
                blurRadius: AppSizes.size15.r,
                offset: Offset(0, AppSizes.size6.h),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                index: 0,
                icon: Icons.home_outlined,
                selectedIcon: Icons.home_rounded,
                label: LocalsKeys.navigationHome.tr(),
                isDark: isDark,
              ),
              _buildNavItem(
                index: 1,
                icon: Icons.shopping_bag_outlined,
                selectedIcon: Icons.shopping_bag_rounded,
                label: LocalsKeys.navigationMyRequest.tr(),
                isDark: isDark,
              ),
              _buildNavItem(
                index: 2,
                icon: Icons.favorite_border_rounded,
                selectedIcon: Icons.favorite_rounded,
                label: LocalsKeys.navigationFavorites.tr(),
                isDark: isDark,
              ),
              _buildNavItem(
                index: 3,
                icon: Icons.person_outline_rounded,
                selectedIcon: Icons.person_rounded,
                label: LocalsKeys.navigationProfile.tr(),
                isDark: isDark,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required IconData selectedIcon,
    required String label,
    required bool isDark,
  }) {
    final bool isSelected = selectedIndex == index;

    final Color activeColor = isDark ? AppColors.gold : AppColors.primary;
    final Color inactiveColor = isDark ? AppColors.cream : AppColors.earthy;
    final Color itemColor = isSelected ? activeColor : inactiveColor;

    return InkWell(
      borderRadius: BorderRadius.circular(AppSizes.size30.r),
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.size14.w,
          vertical: AppSizes.size6.h,
        ),
        decoration: isSelected
            ? BoxDecoration(
                color: activeColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppSizes.size25.r),
              )
            : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? selectedIcon : icon,
              color: itemColor,
              size: AppSizes.size22.sp,
            ),
            SizedBox(height: AppSizes.size2.h),
            Text(
              label,
              style: TextStyle(
                color: itemColor,
                fontSize: AppSizes.size11.sp,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
