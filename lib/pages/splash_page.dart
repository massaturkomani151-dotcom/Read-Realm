import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/constants/app_assets.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/services/push_notifications_service.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/main.dart';
import 'package:library_system/pages/main_nav_page.dart';
import 'package:library_system/pages/notifications_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(AppSizes.splashDuration, () {
      if (!mounted) return;
      print("SAVED TOKEN: ${storage.getString("token")}");

      if (PushNotificationService.pendingInitialMessage != null) {
        final msg = PushNotificationService.pendingInitialMessage!;
        PushNotificationService.pendingInitialMessage = null;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => NotificationsPage(message: msg),
          ),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const MainNavBarPage(),
          ),
        );
      }
    });
  }

            // return storage.getString("token") == null
            //     ? OnboardingFirstPage()
            //     : MainNavBarPage();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.splashBooks, fit: BoxFit.cover),
          Container(color: AppColors.primary.withOpacity(0.72)),
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.horizontalPadding.w,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.menu_book_outlined,
                    size: 82.sp,
                    color: AppColors.offWhite,
                  ),
                  SizedBox(height: AppSizes.size18.h),
                  Text(
                    "app_name".tr(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.offWhite,
                      fontSize: 34.sp,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  SizedBox(height: AppSizes.size12.h),
                  Text(
                    "app_rent_tagline".tr(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.offWhite,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.4,
                    ),
                  ),
                  SizedBox(height: AppSizes.progressSpacing.h),
                  SizedBox(
                    width: AppSizes.progressSize.w,
                    height: AppSizes.progressSize.w,
                    child: CircularProgressIndicator(
                      color: AppColors.background,
                      strokeWidth: AppSizes.progressStrokeWidth.w,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
