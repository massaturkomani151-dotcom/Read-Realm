import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';

class OnboardingFeatureCard extends StatelessWidget {
  final IconData icon;
  final Color iconBackgroundColor;
  final String title;
  final String subtitle;

  const OnboardingFeatureCard({
    super.key,
    required this.icon,
    required this.iconBackgroundColor,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: AppSizes.onboardingFeatureHeight.h,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.whiteSurface,
        borderRadius: BorderRadius.circular(AppSizes.onboardingFeatureRadius.r),
        border: Border.all(
          width: AppSizes.onboardingFeatureBorderWidth.w,
          color: isDark
              ? AppColors.darkOutline
              : AppColors.onboardingFeatureBorder,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSizes.onboardingFeaturePadding.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: AppSizes.onboardingFeatureIconSize.w,
              height: AppSizes.onboardingFeatureIconSize.w,
              color: iconBackgroundColor,
              child: Icon(
                icon,
                color: AppColors.onPrimary,
                size: AppSizes.onboardingFeatureIconFontSize.sp,
              ),
            ),
            SizedBox(height: AppSizes.onboardingFeatureTextSpacing.h),
            Text(
              title,
              style: TextStyle(
                color: colors.onSurface,
                fontSize: AppSizes.onboardingFeatureTitleFontSize.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: AppSizes.onboardingFeatureTextSpacing.h),
            Text(
              subtitle,
              style: TextStyle(
                color: isDark ? AppColors.background : AppColors.grey2,
                fontSize: AppSizes.onboardingFeatureSubtitleFontSize.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
