import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';

class AuthFormField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final String? hintText;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final bool obscureText;
  final String? prefixText;
  final TextStyle? prefixStyle;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool readOnly;

  const AuthFormField({
    super.key,
    required this.label,
    required this.controller,
    this.validator,
    this.hintText,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.obscureText = false,
    this.prefixText,
    this.prefixStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool isPhone = keyboardType == TextInputType.phone;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: AppSizes.authFieldLabelFontSize.sp,
            color: isDark ? AppColors.background : AppColors.onSurface,
          ),
        ),
        SizedBox(height: AppSizes.authFieldLabelSpacing.h),
        TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          obscureText: obscureText,
          readOnly: readOnly,
          textDirection: isPhone ? ui.TextDirection.ltr : null,
          textAlign: isPhone ? TextAlign.right : TextAlign.start,
          style: TextStyle(
            fontSize: AppSizes.authFieldFontSize.sp,
            color: isDark ? AppColors.background : AppColors.black,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            prefixText: prefixText,
            prefixStyle: prefixStyle,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            fillColor: isDark ? AppColors.darkBackground : AppColors.offWhite,
            hintStyle: TextStyle(
              color: isDark ? AppColors.cream : AppColors.earthy,
              fontSize: AppSizes.authFieldFontSize.sp,
            ),
            filled: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSizes.authFieldContentHorizontalPadding.w,
              vertical: AppSizes.authFieldContentVerticalPadding.h,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.authFieldRadius.r),
              borderSide: BorderSide(
                color: isDark ? AppColors.darkOutline : AppColors.border,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.authFieldRadius.r),
              borderSide: BorderSide(
                color: isDark ? AppColors.gold : AppColors.primary,
                width: AppSizes.authFieldFocusedBorderWidth.w,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.authFieldRadius.r),
              borderSide: BorderSide(
                color: AppColors.error,
                width: AppSizes.authFieldBorderWidth.w,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.authFieldRadius.r),
              borderSide: BorderSide(
                color: AppColors.error,
                width: AppSizes.authFieldFocusedBorderWidth.w,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
