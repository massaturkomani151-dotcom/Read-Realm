import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/models/reset_password_model.dart';
import 'package:library_system/models/verify_account_model.dart';
import 'package:library_system/pages/main_nav_page.dart';
import 'package:library_system/providers/auth_provider.dart';
import 'package:library_system/widgets/auth_from_field.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';
import 'package:provider/provider.dart';

class OtpPage extends StatefulWidget {
  final bool isReset;
  final String phoneNumber;

  const OtpPage({super.key, this.isReset = false, this.phoneNumber = ""});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final TextEditingController newPassController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  String otpCode = "";
  bool isNewPassHidden = true;
  bool isConfirmPassHidden = true;

  @override
  void initState() {
    super.initState();
    mobileController.text = widget.phoneNumber;
  }

  @override
  void dispose() {
    newPassController.dispose();
    mobileController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final authProvider = context.watch<AuthProvider>();
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color iconColor = isDark ? AppColors.cream : AppColors.earthy;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.size24.w,
              vertical: widget.isReset ? 70.h : AppSizes.size20.h,
            ),
            child: Column(
              mainAxisAlignment: widget.isReset
                  ? MainAxisAlignment.start
                  : MainAxisAlignment.center,
              children: [
                if (widget.isReset == false) const SizedBox.shrink(),
                if (widget.isReset == true)
                  Column(
                    children: [
                      Text(
                        LocalsKeys.authResetPassword.tr(),
                        style: TextStyle(
                          color: colors.onSurface,
                          fontSize: AppSizes.size28.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: AppSizes.size18.h),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSizes.size16.w,
                          vertical: AppSizes.size16.h,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.darkSurface
                              : AppColors.whiteSurface,
                          border: Border.all(
                            color: isDark
                                ? AppColors.darkOutline
                                : AppColors.border,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(
                            AppSizes.loginFormRadius.r,
                          ),
                        ),
                        child: Form(
                          key: formKey,
                          child: Column(
                            children: [
                              AuthFormField(
                                label: LocalsKeys.authMobileNumber.tr(),
                                controller: mobileController,
                                hintText: "09XXXXXXXX",
                                readOnly: true,
                                keyboardType: TextInputType.phone,
                                prefixIcon: Icon(
                                  Icons.phone_android_outlined,
                                  color: iconColor,
                                  size: AppSizes.size20.sp,
                                ),
                                suffixIcon: Icon(
                                  Icons.lock_outline,
                                  color: iconColor.withOpacity(0.5),
                                  size: AppSizes.size18.sp,
                                ),
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(10),
                                ],
                                validator: (val) {
                                  if (val == null || val.isEmpty) {
                                    return LocalsKeys.validationEnterMobile
                                        .tr();
                                  }
                                  if (!val.startsWith('09')) {
                                    return LocalsKeys.validationPhoneStart09
                                        .tr();
                                  }
                                  if (val.length < 10) {
                                    return LocalsKeys.validationPhone8Digits
                                        .tr();
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: AppSizes.size12.h),
                              AuthFormField(
                                label: LocalsKeys.authNewPassword.tr(),
                                controller: newPassController,
                                obscureText: isNewPassHidden,
                                hintText: "••••••••",
                                prefixIcon: Icon(
                                  Icons.lock_outline,
                                  color: iconColor,
                                  size: AppSizes.size20.sp,
                                ),
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      isNewPassHidden = !isNewPassHidden;
                                    });
                                  },
                                  icon: Icon(
                                    isNewPassHidden
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: iconColor,
                                    size: AppSizes.size20.sp,
                                  ),
                                ),
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(8),
                                ],
                                validator: (val) {
                                  if (val == null || val.isEmpty) {
                                    return LocalsKeys.validationEnterNewPassword
                                        .tr();
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: AppSizes.size12.h),
                              AuthFormField(
                                label: LocalsKeys.authConfirmPassword.tr(),
                                controller: passwordController,
                                obscureText: isConfirmPassHidden,
                                hintText: "••••••••",
                                prefixIcon: Icon(
                                  Icons.lock_outline,
                                  color: iconColor,
                                  size: AppSizes.size20.sp,
                                ),
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      isConfirmPassHidden =
                                          !isConfirmPassHidden;
                                    });
                                  },
                                  icon: Icon(
                                    isConfirmPassHidden
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: iconColor,
                                    size: AppSizes.size20.sp,
                                  ),
                                ),
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(8),
                                ],
                                validator: (val) {
                                  if (val == null || val.isEmpty) {
                                    return LocalsKeys.validationConfirmPassword
                                        .tr();
                                  }
                                  if (val != newPassController.text) {
                                    return LocalsKeys
                                        .validationPasswordsNotMatch
                                        .tr();
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: AppSizes.size24.h),
                    ],
                  ),
                Text(
                  LocalsKeys.authEnterVerificationCode.tr(),
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: AppSizes.size24.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: AppSizes.size18.h),
                Directionality(
                  textDirection: ui.TextDirection.ltr,
                  child: OTPTextField(
                    length: 4,
                    width: MediaQuery.of(context).size.width,
                    fieldWidth: 68.w,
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
                          : AppColors.whiteSurface,
                      borderColor: isDark
                          ? AppColors.darkOutline
                          : AppColors.border,
                      focusBorderColor: isDark
                          ? AppColors.gold
                          : AppColors.primary,
                    ),
                    onChanged: (pin) {
                      otpCode = pin;
                    },
                    onCompleted: (pin) {
                      otpCode = pin;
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
                    backgroundColor: isDark
                        ? AppColors.gold
                        : AppColors.primary,
                  ),
                  onPressed: authProvider.isloading
                      ? null
                      : () async {
                          if (otpCode.length < 4) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "validation.enter_verification_code".tr(),
                                ),
                              ),
                            );
                            return;
                          }
                          if (widget.isReset) {
                            if (formKey.currentState?.validate() ?? false) {
                              await authProvider.resetPassword(
                                resetInfo: ResetPasswordModel(
                                  phone: mobileController.text.trim(),
                                  code: otpCode,
                                  password: newPassController.text,
                                  password_confirmation:
                                      passwordController.text,
                                ),
                              );
                              if (!context.mounted) return;
                              if (authProvider.isPasswordReset) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MainNavBarPage(),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(authProvider.message)),
                                );
                              }
                            }
                          } else {
                            await authProvider.verifyAccount(
                              verifyInfo: VerifyAccountModel(
                                phone: widget.phoneNumber,
                                code: otpCode,
                              ),
                            );
                            if (!context.mounted) return;
                            if (authProvider.isVerified) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MainNavBarPage(),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(authProvider.message)),
                              );
                            }
                          }
                        },
                  child: authProvider.isloading
                      ? SizedBox(
                          height: AppSizes.size20.h,
                          width: AppSizes.size20.h,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: isDark
                                ? AppColors.primary
                                : AppColors.onPrimary,
                          ),
                        )
                      : Text(
                          LocalsKeys.authVerify.tr(),
                          style: TextStyle(
                            color: isDark
                                ? AppColors.primary
                                : AppColors.onPrimary,
                            fontSize: AppSizes.size15.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
