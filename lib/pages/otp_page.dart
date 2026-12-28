import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/pages/main_nav_page.dart';
import 'package:library_system/widgets/auth_from_field.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';

class OtpPage extends StatelessWidget {
  final TextEditingController newPassController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final bool isReset;
  OtpPage({super.key, this.isReset = false});
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSizes.size20.w),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isReset)
                Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        LocalsKeys.authResetPassword.tr(),
                        style: TextStyle(
                          color: colors.onSurface,
                          fontSize: AppSizes.size28.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      //  SizedBox(height: AppSizes.size25.h),
                      // const Divider(color: Color(0xFFE5DEC9)),
                      SizedBox(height: AppSizes.size15.h),
                      AuthFormField(
                        label: LocalsKeys.authMobileNumber.tr(),
                        controller: mobileController,
                        hintText: "XXXXXXXX",
                        prefixText: '+963 09',
                        prefixStyle: TextStyle(
                          color: AppColors.black,
                          fontSize: AppSizes.authFieldFontSize.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(8),
                        ],
                        validator: (val) {
                          if (val == null || val.isEmpty) {
                            return LocalsKeys.validationEnterMobile.tr();
                          }
                          if (val.length < 8) {
                            return LocalsKeys.validationPhone8Digits.tr();
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: AppSizes.size12.h),
                      AuthFormField(
                        label: LocalsKeys.authNewPassword.tr(),
                        controller: newPassController,
                        obscureText: true,
                        inputFormatters: [LengthLimitingTextInputFormatter(8)],
                        hintText: "••••••••",

                        validator: (val) {
                          if (val == null || val.isEmpty) {
                            return LocalsKeys.validationEnterNewPassword.tr();
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: AppSizes.size12.h),
                      AuthFormField(
                        label: LocalsKeys.authConfirmPassword.tr(),
                        controller: passwordController,
                        obscureText: true,
                        inputFormatters: [LengthLimitingTextInputFormatter(8)],
                        hintText: "••••••••",

                        validator: (val) {
                          if (val == null || val.isEmpty) {
                            return LocalsKeys.validationConfirmPassword.tr();
                          }
                          if (val != newPassController.text) {
                            return LocalsKeys.validationPasswordsNotMatch.tr();
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),

              SizedBox(height: AppSizes.size25.h),
              Divider(color: isDark ? AppColors.darkOutline : AppColors.cream),
              SizedBox(height: AppSizes.size15.h),
              SizedBox(height: AppSizes.size15.h),
              Text(
                LocalsKeys.authEnterVerificationCode.tr(),
                style: TextStyle(
                  color: colors.onSurface,
                  fontSize: AppSizes.size24.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: AppSizes.size30.h),
              Directionality(
                textDirection: ui.TextDirection.ltr,
                child: OTPTextField(
                  length: 4,
                  width: MediaQuery.of(context).size.width,
                  fieldWidth: AppSizes.size55.w,
                  style: TextStyle(
                    fontSize: AppSizes.size18.sp,
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                  textFieldAlignment: MainAxisAlignment.spaceAround,
                  fieldStyle: FieldStyle.box,
                  otpFieldStyle: OtpFieldStyle(
                    backgroundColor: isDark
                        ? AppColors.darkSurface
                        : AppColors.offWhite,
                    borderColor: isDark
                        ? AppColors.darkOutline
                        : AppColors.putty,
                    focusBorderColor: isDark
                        ? AppColors.gold
                        : AppColors.primary,
                  ),
                  onCompleted: (pin) {
                    if (!isReset) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MainNavBarPage(),
                        ),
                      );
                    }
                  },
                ),
              ),

              SizedBox(height: AppSizes.size30.h),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.size10.r),
                  ),
                  minimumSize: Size(double.infinity, AppSizes.size50.h),
                  backgroundColor: isDark ? AppColors.gold : AppColors.primary,
                ),

                onPressed: () {
                  if (isReset) {
                    if (formKey.currentState?.validate() ?? false) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MainNavBarPage(),
                        ),
                      );
                    }
                  } else {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => MainNavBarPage()),
                    );
                  }
                },
                child: Text(
                  LocalsKeys.authVerify.tr(),
                  style: TextStyle(
                    color: isDark ? AppColors.primary : AppColors.onPrimary,
                    fontSize: AppSizes.size15.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
