import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/models/sign_up_model.dart';
import 'package:library_system/pages/login_page.dart';
import 'package:library_system/pages/otp_page.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/providers/auth_provider.dart';
import 'package:library_system/widgets/app_logo.dart';
import 'package:library_system/widgets/auth_from_field.dart';
import 'package:library_system/widgets/auth_navigation_prompt.dart';
import 'package:provider/provider.dart';

class SignUpPage extends StatelessWidget {
  SignUpPage({super.key});
  final TextEditingController passController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: AppSizes.signupTopSpacing.h),
              AppLogo(
                size: AppSizes.signupLogoSize.w,
                radius: AppSizes.signupLogoRadius.r,
              ),

              SizedBox(height: AppSizes.signupSectionSpacing.h),
              Text(
                LocalsKeys.authSignUp.tr(),
                style: TextStyle(
                  color: isDark ? AppColors.background : AppColors.onSurface,
                  fontSize: AppSizes.signupTitleFontSize.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: AppSizes.signupDescriptionSpacing.h),
              Text(
                LocalsKeys.authCreateAccountDescription.tr(),
                style: TextStyle(
                  color: isDark ? AppColors.background : AppColors.grey2,
                  fontSize: AppSizes.signupDescriptionFontSize.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: AppSizes.signupSectionSpacing.h),
              Container(
                margin: EdgeInsets.symmetric(
                  horizontal: AppSizes.signupFormHorizontalMargin.w,
                ),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : AppColors.onPrimary,
                  border: Border.all(
                    color: isDark ? AppColors.darkOutline : AppColors.cream,
                    width: AppSizes.signupFormBorderWidth.w,
                  ),
                  borderRadius: BorderRadius.circular(
                    AppSizes.signupFormRadius.r,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.signupFormHorizontalPadding.w,
                    vertical: AppSizes.signupFormVerticalPadding.h,
                  ),
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AuthFormField(
                          label: LocalsKeys.authFullName.tr(),
                          controller: nameController,
                          hintText: "e.g., Sara Al-Ahmad",
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) {
                              return LocalsKeys.validationEnterName.tr();
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: AppSizes.signupFieldSpacing.h),
                        AuthFormField(
                          label: LocalsKeys.authEmail.tr(),
                          controller: emailController,
                          hintText: "e.g., sara@email.com",
                          keyboardType: TextInputType.emailAddress,
                          validator: (String? value) {
                            final RegExp emailValid = RegExp(
                              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                            );
                            if (value == null || value.isEmpty) {
                              return LocalsKeys.validationEnterEmail.tr();
                            } else if (!emailValid.hasMatch(value)) {
                              return LocalsKeys.validationValidEmail.tr();
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: AppSizes.signupFieldSpacing.h),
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
                        SizedBox(height: AppSizes.signupFieldSpacing.h),
                        AuthFormField(
                          label: LocalsKeys.authPassword.tr(),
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
                        SizedBox(height: AppSizes.signupFieldSpacing.h),
                        AuthFormField(
                          label: LocalsKeys.authConfirmPassword.tr(),
                          controller: passwordController,
                          hintText: "••••••••",
                          obscureText: true,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(8),
                          ],
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return LocalsKeys.validationConfirmPassword.tr();
                            }
                            if (val != passController.text) {
                              return LocalsKeys.validationPasswordsNotMatch
                                  .tr();
                            }
                            return null;
                          },
                        ),

                        SizedBox(height: AppSizes.signupButtonSpacing.h),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppSizes.signupButtonRadius.r,
                              ),
                            ),
                            minimumSize: Size(
                              double.infinity,
                              AppSizes.signupButtonHeight.h,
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
                                    final Provider = context
                                        .read<AuthProvider>();
                                    await Provider.signUp(
                                      signUpInfo: SignUpModel(
                                        name: nameController.text.trim(),
                                        email: emailController.text.trim(),
                                        phone: mobileController.text.trim(),
                                        password: passController.text.trim(),
                                      ),
                                    );
                                    if (Provider.isSignedUp) {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) {
                                            return OtpPage(
                                              isReset: false,
                                               phoneNumber:mobileController.text,
                                            );
                                          },
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(Provider.message),
                                        ),
                                      );
                                    }
                                  }
                                },
                          child: Text(
                            LocalsKeys.authCreateAccountContinue.tr(),
                            style: TextStyle(
                              color: isDark
                                  ? AppColors.primary
                                  : AppColors.onPrimary,
                              fontSize: AppSizes.signupButtonFontSize.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: AppSizes.signupFooterSpacing.h),
              AuthNavigationPrompt(
                prompt: LocalsKeys.authAlreadyHaveAccount.tr(),
                action: LocalsKeys.authLogin.tr(),
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return LoginPage();
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: AppSizes.signupBottomSpacing.h),
            ],
          ),
        ),
      ),
    );
  }
}
