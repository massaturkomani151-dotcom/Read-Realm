
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';

class AuthNavigationPrompt extends StatelessWidget {
  final String prompt;
  final String action;
  final VoidCallback onTap;

  const AuthNavigationPrompt({
    super.key,
    required this.prompt,
    required this.action,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          prompt,
          style: TextStyle(fontSize: AppSizes.authFooterFontSize.sp),
        ),
        InkWell(
          onTap: onTap,
          child: Text(
            action,
            style: TextStyle(
              color: AppColors.secondary,
              fontWeight: FontWeight.bold,
              fontSize: AppSizes.authFooterFontSize.sp,
            ),
          ),
        ),
      ],
    );
  }
}
