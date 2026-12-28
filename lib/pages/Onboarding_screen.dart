import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/core/constants/app_assets.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/pages/login_page.dart';
import 'package:library_system/pages/main_nav_page.dart';
import 'package:library_system/pages/sign_up_page.dart';
import 'package:library_system/widgets/auth_navigation_prompt.dart';
import 'package:library_system/widgets/on_boarding_feature_card.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,

        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          LocalsKeys.onboardingWelcome.tr(),
          style: TextStyle(
            color: AppColors.background,
            fontSize: AppSizes.onboardingWelcomeFontSize.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.onboardingActionRightPadding.w,
            ),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.onPrimary,
                side: const BorderSide(color: AppColors.onboardingSkipBorder),
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.onboardingSkipHorizontalPadding.w,
                ),
                minimumSize: Size(0, AppSizes.onboardingSkipHeight.h),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => MainNavBarPage()),
                );
              },
              child: Text(
                LocalsKeys.commonSkip.tr(),
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: AppSizes.onboardingSkipFontSize.sp,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: AppSizes.onboardingSectionSpacing.h),
            Padding(
              padding: EdgeInsets.all(AppSizes.onboardingOuterPadding.r),
              child: Container(
                padding: EdgeInsets.all(AppSizes.onboardingHeroPadding.r),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(
                    AppSizes.onboardingHeroRadius.r,
                  ),
                ),
                width: double.infinity,
                height: AppSizes.onboardingHeroHeight.h,
                child: Column(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(
                          AppSizes.onboardingHeroImageRadius.r,
                        ),
                        child: Image.asset(
                          AppAssets.onboardingHeroImage,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: AppSizes.onboardingHeroCaptionSpacing.h),

                    Center(
                      child: Text(
                        LocalsKeys.onboardingLuxuryReading.tr(),
                        style: TextStyle(
                          color: AppColors.onPrimary,
                          fontSize: AppSizes.onboardingHeroCaptionFontSize.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Text(
              LocalsKeys.onboardingTitle.tr(),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.onSurface,
                fontSize: AppSizes.onboardingTitleFontSize.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: AppSizes.onboardingSectionSpacing.h),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.onboardingDescriptionHorizontalPadding.w,
              ),
              child: Text(
                LocalsKeys.onboardingDescription.tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: colors.onSurface,
                  fontSize: AppSizes.onboardingDescriptionFontSize.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: AppSizes.onboardingSectionSpacing.h),
            Padding(
              padding: EdgeInsets.all(AppSizes.onboardingOuterPadding.r),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: OnboardingFeatureCard(
                      icon: Icons.delivery_dining_outlined,
                      iconBackgroundColor: AppColors.secondary,
                      title: LocalsKeys.onboardingFastDelivery.tr(),
                      subtitle: LocalsKeys.onboardingLiveTracking.tr(),
                    ),
                  ),
                  SizedBox(width: AppSizes.onboardingFeatureGap.w),
                  Expanded(
                    child: OnboardingFeatureCard(
                      icon: Icons.book,
                      iconBackgroundColor: AppColors.primary,
                      title: LocalsKeys.onboardingCuratedLibrary.tr(),
                      subtitle: LocalsKeys.onboardingDiverseBooks.tr(),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(AppSizes.onboardingOuterPadding.r),
              child: Container(
                width: double.infinity,
                height: AppSizes.onboardingAlertHeight.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    AppSizes.onboardingAlertRadius.r,
                  ),
                  color: isDark
                      ? AppColors.darkSurface
                      : AppColors.onboardingAlertBackground,
                ),
                child: Padding(
                  padding: EdgeInsets.all(AppSizes.onboardingAlertPadding.r),
                  child: Row(
                    children: [
                      Container(
                        width: AppSizes.onboardingAlertIconSize.w,
                        height: AppSizes.onboardingAlertIconSize.w,
                        color: AppColors.tertiary,
                        child: Icon(
                          Icons.notifications_active_outlined,
                          color: AppColors.onPrimary,
                          size: AppSizes.onboardingAlertIconFontSize.sp,
                        ),
                      ),
                      SizedBox(width: AppSizes.onboardingAlertIconGap.w),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              LocalsKeys.onboardingSmartAlerts.tr(),
                              style: TextStyle(
                                color: isDark
                                    ? AppColors.gold
                                    : AppColors.onboardingAlertText,
                                fontSize:
                                    AppSizes.onboardingAlertTitleFontSize.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(
                              height: AppSizes.onboardingAlertTextSpacing.h,
                            ),
                            Text(
                              LocalsKeys.onboardingReminders.tr(),
                              style: TextStyle(
                                color: isDark
                                    ? AppColors.background
                                    : AppColors.onboardingAlertText,
                                fontSize: AppSizes
                                    .onboardingFeatureSubtitleFontSize
                                    .sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: AppSizes.onboardingActionSpacing.h),
            Padding(
              padding: EdgeInsets.all(AppSizes.onboardingOuterPadding.r),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      AppSizes.onboardingActionRadius.r,
                    ),
                  ),
                  minimumSize: Size(
                    double.infinity,
                    AppSizes.onboardingLoginButtonHeight.h,
                  ),
                  backgroundColor: isDark ? AppColors.gold : AppColors.primary,
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return LoginPage();
                      },
                    ),
                  );
                },
                child: Text(
                  LocalsKeys.authLogin.tr(),
                  style: TextStyle(
                    color: isDark ? AppColors.primary : AppColors.onPrimary,
                    fontSize: AppSizes.onboardingLoginFontSize.sp,
                  ),
                ),
              ),
            ),
            SizedBox(height: AppSizes.onboardingSignupSpacing.h),
            AuthNavigationPrompt(
              prompt: LocalsKeys.authDontHaveAccount.tr(),
              action: LocalsKeys.authSignUp.tr(),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return SignUpPage();
                    },
                  ),
                );
              },
            ),

            SizedBox(height: AppSizes.onboardingBottomSpacing.h),
          ],
        ),
      ),
    );
  }
}
