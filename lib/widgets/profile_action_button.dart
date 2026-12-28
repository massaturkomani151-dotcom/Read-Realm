import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';

class ProfileActionButton extends StatelessWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final String label;
  final double labelFontSize;

  const ProfileActionButton({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.label,
    required this.labelFontSize,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(
        icon,
        size: AppSizes.size18.sp,
        color: isDark ? AppColors.gold : AppColors.primary,
      ),
      label: Text(
        label,
        style: TextStyle(
          color: isDark ? AppColors.background : AppColors.primary,
          fontSize: labelFontSize.sp,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: isDark
            ? AppColors.darkBackground
            : AppColors.profileActionBackground,

        elevation: AppSizes.size0,
        padding: EdgeInsets.symmetric(vertical: AppSizes.size10.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.size10.r),
        ),
      ),
    );
  }
}
