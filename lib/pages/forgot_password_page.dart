import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/constants/app_assets.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/pages/otp_page.dart';
import 'package:library_system/providers/auth_provider.dart';
import 'package:library_system/widgets/auth_from_field.dart';
import 'package:provider/provider.dart';

class ForgotPasswordPage extends StatelessWidget {
  ForgotPasswordPage({super.key});

  final TextEditingController mobileController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final authProvider = context.watch<AuthProvider>();
    final Color iconColor = isDark ? AppColors.cream : AppColors.earthy;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          ClipPath(
            clipper: ForgotPasswordHeaderClipper(),
            child: SizedBox(
              height: 190.h,
              width: double.infinity,
              child: Image.asset(
                AppAssets.onboardingLibrary,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Expanded(
            child: SafeArea(
              top: false,
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.horizontalPadding.w,
                  vertical: AppSizes.size16.h,
                ),
                child: Column(
                  children: [
                    Text(
                      LocalsKeys.authForgotPassword.tr(),
                      style: TextStyle(
                        color: isDark
                            ? AppColors.background
                            : AppColors.onSurface,
                        fontSize: AppSizes.size24.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: AppSizes.size18.h),
                    Container(
                      width: AppSizes.loginFormWidth.w,
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSizes.loginFormHorizontalPadding.w,
                        vertical: AppSizes.loginFormVerticalPadding.h,
                      ),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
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
                              keyboardType: TextInputType.phone,
                              prefixIcon: Icon(
                                Icons.phone_android_outlined,
                                color: iconColor,
                                size: AppSizes.size20.sp,
                              ),
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(10),
                              ],
                              validator: (val) {
                                if (val == null || val.isEmpty) {
                                  return LocalsKeys.validationEnterMobile.tr();
                                }
                                if (!val.startsWith('09')) {
                                  return LocalsKeys.validationPhoneStart09.tr();
                                }
                                if (val.length < 10) {
                                  return LocalsKeys.validationPhone8Digits.tr();
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: AppSizes.size24.h),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppSizes.size10.r,
                                  ),
                                ),
                                minimumSize: Size(
                                  double.infinity,
                                  AppSizes.size50.h,
                                ),
                                backgroundColor: isDark
                                    ? AppColors.gold
                                    : AppColors.primary,
                              ),
                              onPressed: authProvider.isloading
                                  ? null
                                  : () async {
                                      if (formKey.currentState?.validate() ??
                                          false) {
                                        await authProvider.forgotPassword(
                                          phone: mobileController.text.trim(),
                                        );

                                        if (!context.mounted) return;
                                        if (authProvider.isCodeSent) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                authProvider.message,
                                              ),
                                            ),
                                          );
                                          Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => OtpPage(
                                                isReset: true,
                                                phoneNumber: mobileController
                                                    .text
                                                    .trim(),
                                              ),
                                            ),
                                          );
                                        } else {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                authProvider.message,
                                              ),
                                            ),
                                          );
                                        }
                                      }
                                    },
                              child: authProvider.isloading
                                  ? SizedBox(
                                      height: 22,
                                      width: 22,
                                      child: CircularProgressIndicator(
                                        color: isDark
                                            ? AppColors.primary
                                            : AppColors.onPrimary,
                                        strokeWidth: 2.5,
                                      ),
                                    )
                                  : Text(
                                      LocalsKeys.authSendOtp.tr(),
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
                    SizedBox(height: AppSizes.size20.h),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        "Back to Login",
                        style: TextStyle(
                          color: AppColors.secondary,
                          fontSize: AppSizes.size13.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(height: AppSizes.size14.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ForgotPasswordHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path()
      ..lineTo(0, size.height - 18)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height + 8,
        size.width,
        size.height - 18,
      )
      ..lineTo(size.width, 0)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
