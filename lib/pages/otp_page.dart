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

  OtpPage({super.key, this.isReset = false, this.phoneNumber = ""});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final TextEditingController newPassController = TextEditingController();

  final TextEditingController mobileController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  String otpCode = "";

  @override
  void initState() {
    super.initState();
    mobileController.text = widget.phoneNumber;
  }
  

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final authProvider = context.watch<AuthProvider>();
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSizes.size20.w),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.isReset)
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
                        hintText: "09XXXXXXXX",

                        prefixStyle: TextStyle(
                          color: AppColors.black,
                          fontSize: AppSizes.authFieldFontSize.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        validator: (val) {
                          if (val == null || val.isEmpty) {
                            return LocalsKeys.validationEnterMobile.tr();
                          }
                          if (val.length < 10) {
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
                  backgroundColor: isDark ? AppColors.gold : AppColors.primary,
                ),

                onPressed: authProvider.isloading
                    ? null
                    : () async {
                        if (otpCode.length < 4) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please enter the 4-digit code"),
                            ),
                          );
                          return;
                        }
                        final provider = context.read<AuthProvider>();
                        if (widget.isReset) {
                          if (formKey.currentState?.validate() ?? false) {
                            await provider.resetPassword(
                              resetInfo: ResetPasswordModel(
                                phone: mobileController.text.trim(),
                                code: otpCode,
                                password: newPassController.text,
                                password_confirmation: passwordController.text,
                              ),
                            );

                            if (provider.isPasswordReset) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MainNavBarPage(),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(provider.message)),
                              );
                            }
                          }
                        } else {
                          await provider.verifyAccount(
                            verifyInfo: VerifyAccountModel(
                              phone: widget.phoneNumber,
                              code: otpCode,
                            ),
                          );

                          if (provider.isVerified) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MainNavBarPage(),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(provider.message)),
                            );
                          }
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
