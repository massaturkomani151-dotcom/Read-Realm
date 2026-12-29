import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/pages/otp_page.dart';
import 'package:library_system/providers/auth_provider.dart';
import 'package:library_system/widgets/app_logo.dart';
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

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSizes.size20.w),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppLogo(
                  size: AppSizes.loginLogoSize.w,
                  radius: AppSizes.loginLogoRadius.r,
                ),
                SizedBox(height: AppSizes.size20.h),
                Text(
                  LocalsKeys.authForgotPassword.tr(),
                  style: TextStyle(
                    color: isDark ? AppColors.background : AppColors.onSurface,
                    fontSize: AppSizes.size24.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: AppSizes.size25.h),
                AuthFormField(
                  label: LocalsKeys.authMobileNumber.tr(),
                  controller: mobileController,
                  hintText: "09XXXXXXXX",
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
                SizedBox(height: AppSizes.size25.h),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.size10.r),
                    ),
                    minimumSize: Size(double.infinity, AppSizes.size50.h),
                    backgroundColor:
                        isDark ? AppColors.gold : AppColors.primary,
                  ),
                  onPressed: authProvider.isloading
                      ? null
                      : () async {
                          if (formKey.currentState?.validate() ?? false) {
                            final provider = context.read<AuthProvider>();
                            await provider.forgotPassword(
                              phone: mobileController.text.trim(),
                            );

                            if (provider.isCodeSent) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(provider.message)),
                              );
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => OtpPage(
                                    isReset: true,
                                    phoneNumber: mobileController.text.trim(),
                                  ),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(provider.message)),
                              );
                            }
                          }
                        },
                  child: authProvider.isloading
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : Text(
                          "Send Code",
                          style: TextStyle(
                            color: isDark
                                ? AppColors.primary
                                : AppColors.onPrimary,
                            fontSize: AppSizes.size15.sp,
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
