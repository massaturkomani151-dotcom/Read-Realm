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
  });

  @override
  Widget build(BuildContext context) {
    final bool isPhone = keyboardType == TextInputType.phone;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: AppSizes.authFieldLabelFontSize.sp,
          ),
        ),
        SizedBox(height: AppSizes.authFieldLabelSpacing.h),
        Directionality(
          textDirection: isPhone
              ? ui.TextDirection.ltr
              : Directionality.of(context),
          child: TextFormField(
            controller: controller,
            validator: validator,
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,
            obscureText: obscureText,
            textDirection: keyboardType == TextInputType.phone
                ? ui.TextDirection.ltr
                : null,
            textAlign: keyboardType == TextInputType.phone
                ? TextAlign.left
                : TextAlign.start,

            style: TextStyle(
              fontSize: AppSizes.authFieldFontSize.sp,
              color: AppColors.black,
            ),
            decoration: InputDecoration(
              hintText: hintText,
              prefixText: prefixText,
              prefixStyle: prefixStyle,
              fillColor: AppColors.offWhite,
              hintStyle: TextStyle(
                color: AppColors.earthy,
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
                  color: AppColors.putty,
                  width: AppSizes.authFieldBorderWidth.w,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.authFieldRadius.r),
                borderSide: BorderSide(
                  color: AppColors.putty,
                  width: AppSizes.authFieldFocusedBorderWidth.w,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
