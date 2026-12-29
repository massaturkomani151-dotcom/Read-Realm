import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/constants/app_assets.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/main.dart';
import 'package:library_system/pages/home_page.dart';
import 'package:library_system/pages/main_nav_page.dart';
import 'package:library_system/pages/onboarding_screen.dart';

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
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return storage.getString("token") == null
                ? OnboardingScreen()
                : MainNavBarPage();
            // return storage.getString("token")==null ? OnboardingScreen() :HomePage();
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.primary,
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.horizontalPadding.w,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: AppSizes.logoSize.w,
                height: AppSizes.logoSize.w,
                padding: EdgeInsets.all(AppSizes.logoPadding.r),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(AppSizes.logoRadius.r),
                  border: Border.all(
                    width: AppSizes.logoBorderWidth.w,
                    color: AppColors.border,
                  ),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: AppSizes.logoShadowBlur.r,
                      offset: Offset(0, AppSizes.logoShadowOffsetY.h),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                    AppSizes.logoImageRadius.r,
                  ),
                  child: Image.asset(AppAssets.logo, fit: BoxFit.cover),
                ),
              ),
              SizedBox(height: AppSizes.logoTitleSpacing.h),
              Text(
                "app_name".tr(),
                style: TextStyle(
                  color: AppColors.background,
                  fontSize: AppSizes.appNameFontSize.sp,
                  fontWeight: FontWeight.bold,
                  letterSpacing: AppSizes.appNameLetterSpacing,
                ),
              ),
              SizedBox(height: AppSizes.textSpacing.h),
              Container(
                width: AppSizes.underlineWidth.w,
                height: AppSizes.underlineHeight.h,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(
                    AppSizes.underlineRadius.r,
                  ),
                ),
              ),
              SizedBox(height: AppSizes.textSpacing.h),
              Text(
                "app_tagline".tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.white1,
                  fontSize: AppSizes.taglineFontSize.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: AppSizes.rentTaglineSpacing.h),
              Text(
                "app_rent_tagline".tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.grey,
                  fontSize: AppSizes.rentTaglineFontSize.sp,
                ),
              ),

              SizedBox(height: AppSizes.progressSpacing.h),
              SizedBox(
                width: AppSizes.progressSize.w,
                height: AppSizes.progressSize.w,
                child: CircularProgressIndicator(
                  color: AppColors.gold,
                  strokeWidth: AppSizes.progressStrokeWidth.w,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
