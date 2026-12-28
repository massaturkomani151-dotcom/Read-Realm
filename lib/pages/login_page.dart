import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/pages/main_nav_page.dart';
import 'package:library_system/pages/otp_page.dart';
import 'package:library_system/pages/sign_up_page.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/widgets/app_logo.dart';
import 'package:library_system/widgets/auth_from_field.dart';
import 'package:library_system/widgets/auth_navigation_prompt.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: AppSizes.loginTopSpacing.h),
              AppLogo(
                size: AppSizes.loginLogoSize.w,
                radius: AppSizes.loginLogoRadius.r,
              ),
              SizedBox(height: AppSizes.loginHeaderSpacing.h),
              Text(
                LocalsKeys.authLogin.tr(),
                style: TextStyle(
                  color: isDark ? AppColors.background : AppColors.onSurface,
                  fontSize: AppSizes.loginTitleFontSize.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: AppSizes.loginDescriptionSpacing.h),
              Text(
                LocalsKeys.authLoginWelcome.tr(),
                style: TextStyle(
                  color: AppColors.grey2,
                  fontSize: AppSizes.loginDescriptionFontSize.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: AppSizes.loginFormTopSpacing.h),
              Container(
                width: AppSizes.loginFormWidth.w,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : AppColors.onPrimary,
                  border: Border.all(
                    color: isDark ? AppColors.darkOutline : AppColors.cream,
                    width: AppSizes.loginFormBorderWidth.w,
                  ),
                  borderRadius: BorderRadius.circular(
                    AppSizes.loginFormRadius.r,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.loginFormHorizontalPadding.w,
                    vertical: AppSizes.loginFormVerticalPadding.h,
                  ),
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AuthFormField(
                          label: LocalsKeys.authMobileNumber.tr(),
                          controller: mobileController,
                          hintText: "XXXXXXXX",
                          prefixText: "+963 09 ",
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
                        SizedBox(height: AppSizes.loginFieldSpacing.h),
                        AuthFormField(
                          label: "auth.password".tr(),
                          controller: passController,
                          hintText: "••••••••",
                          obscureText: true,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(8),
                          ],
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return LocalsKeys.validationEnterPassword.tr();
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: AppSizes.loginForgotPasswordSpacing.h),
                        Align(
                          alignment: Alignment.centerRight,
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => OtpPage(isReset: true),
                                ),
                              );
                            },
                            child: Text(
                              LocalsKeys.authForgotPassword.tr(),
                              style: TextStyle(
                                fontSize:
                                    AppSizes.loginForgotPasswordFontSize.sp,
                                color: isDark
                                    ? AppColors.gold
                                    : AppColors.secondary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: AppSizes.loginButtonSpacing.h),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppSizes.loginButtonRadius.r,
                              ),
                            ),
                            minimumSize: Size(
                              double.infinity,
                              AppSizes.loginButtonHeight.h,
                            ),
                            backgroundColor: isDark
                                ? AppColors.gold
                                : AppColors.primary,
                          ),
                          onPressed: () {
                            if (formKey.currentState?.validate() ?? false) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return MainNavBarPage();
                                  },
                                ),
                              );
                            }
                          },
                          child: Text(
                            LocalsKeys.authEnterLibrary.tr(),
                            style: TextStyle(
                              color: AppColors.onPrimary,
                              fontSize: AppSizes.loginButtonFontSize.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: AppSizes.loginFooterSpacing.h),
              AuthNavigationPrompt(
                prompt: LocalsKeys.authDontHaveAccount.tr(),
                action: LocalsKeys.authCreateAccount.tr(),
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SignUpPage();
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: AppSizes.loginBottomSpacing.h),
            ],
          ),
        ),
      ),
    );
  }
}
