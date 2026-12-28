import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';

class ProfileEditField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final int? maxLength;
  final String? counterText;

  const ProfileEditField({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.maxLength,
    this.counterText,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: colors.onSurface,
            fontWeight: FontWeight.bold,
            fontSize: AppSizes.size13.sp,
          ),
        ),
        SizedBox(height: AppSizes.size8.h),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLength: maxLength,
          style: TextStyle(
            fontSize: AppSizes.size14.sp,
            color: colors.onSurface,
          ),
          decoration: InputDecoration(
            counterText: counterText,
            filled: true,
            fillColor: isDark
                ? AppColors.darkBackground
                : AppColors.profileActionBackground,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.size12.r),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
