import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/constants/app_assets.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/models/sign_up_model.dart';
import 'package:library_system/pages/login_page.dart';
import 'package:library_system/pages/otp_page.dart';
import 'package:library_system/providers/auth_provider.dart';
import 'package:library_system/widgets/auth_from_field.dart';
import 'package:library_system/widgets/auth_navigation_prompt.dart';
import 'package:provider/provider.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController passController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController confirmPassController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;

  @override
  void dispose() {
    passController.dispose();
    nameController.dispose();
    mobileController.dispose();
    emailController.dispose();
    confirmPassController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color iconColor = isDark ? AppColors.cream : AppColors.earthy;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          ClipPath(
            clipper: SignUpHeaderClipper(),
            child: SizedBox(
              height: 190.h,
              width: double.infinity,
              child: Image.asset(
                AppAssets.onboardingLibrarySecond,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Expanded(
            child: SafeArea(
              top: false,
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: AppSizes.size10.h),
                      Text(
                        LocalsKeys.authSignUp.tr(),
                        style: TextStyle(
                          color: isDark
                              ? AppColors.background
                              : AppColors.onSurface,
                          fontSize: AppSizes.size24.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: AppSizes.size4.h),
                      Text(
                        LocalsKeys.authCreateAccountDescription.tr(),
                        style: TextStyle(
                          color: isDark ? AppColors.cream : AppColors.grey2,
                          fontSize: AppSizes.signupDescriptionFontSize.sp,
                        ),
                      ),
                      SizedBox(height: AppSizes.size14.h),
                      Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: AppSizes.signupFormHorizontalMargin.w,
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
                            AppSizes.signupFormRadius.r,
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSizes.signupFormHorizontalPadding.w,
                            vertical: AppSizes.size14.h,
                          ),
                          child: Form(
                            key: formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AuthFormField(
                                  label: LocalsKeys.authFullName.tr(),
                                  controller: nameController,
                                  hintText: "e.g., Sara Al-Ahmad",
                                  prefixIcon: Icon(
                                    Icons.person_outline,
                                    color: iconColor,
                                    size: AppSizes.size20.sp,
                                  ),
                                  validator: (val) {
                                    if (val == null || val.trim().isEmpty) {
                                      return LocalsKeys.validationEnterName
                                          .tr();
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: AppSizes.size10.h),
                                AuthFormField(
                                  label: LocalsKeys.authEmail.tr(),
                                  controller: emailController,
                                  hintText: "e.g., sara@email.com",
                                  keyboardType: TextInputType.emailAddress,
                                  prefixIcon: Icon(
                                    Icons.email_outlined,
                                    color: iconColor,
                                    size: AppSizes.size20.sp,
                                  ),
                                  validator: (String? value) {
                                    final RegExp emailValid = RegExp(
                                      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                                    );
                                    if (value == null || value.isEmpty) {
                                      return LocalsKeys.validationEnterEmail
                                          .tr();
                                    } else if (!emailValid.hasMatch(value)) {
                                      return LocalsKeys.validationValidEmail
                                          .tr();
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: AppSizes.size10.h),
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
                                SizedBox(height: AppSizes.size10.h),
                                AuthFormField(
                                  label: LocalsKeys.authPassword.tr(),
                                  controller: passController,
                                  hintText: "••••••••",
                                  obscureText: isPasswordHidden,
                                  prefixIcon: Icon(
                                    Icons.lock_outline,
                                    color: iconColor,
                                    size: AppSizes.size20.sp,
                                  ),
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        isPasswordHidden = !isPasswordHidden;
                                      });
                                    },
                                    icon: Icon(
                                      isPasswordHidden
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
                                      return LocalsKeys.validationEnterPassword
                                          .tr();
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: AppSizes.size10.h),
                                AuthFormField(
                                  label: LocalsKeys.authConfirmPassword.tr(),
                                  controller: confirmPassController,
                                  hintText: "••••••••",
                                  obscureText: isConfirmPasswordHidden,
                                  prefixIcon: Icon(
                                    Icons.lock_outline,
                                    color: iconColor,
                                    size: AppSizes.size20.sp,
                                  ),
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        isConfirmPasswordHidden =
                                            !isConfirmPasswordHidden;
                                      });
                                    },
                                    icon: Icon(
                                      isConfirmPasswordHidden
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
                                      return LocalsKeys
                                          .validationConfirmPassword
                                          .tr();
                                    }
                                    if (val != passController.text) {
                                      return LocalsKeys
                                          .validationPasswordsNotMatch
                                          .tr();
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: AppSizes.size18.h),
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
                                          if (formKey.currentState
                                                  ?.validate() ??
                                              false) {
                                            final provider = context
                                                .read<AuthProvider>();
                                            await provider.signUp(
                                              signUpInfo: SignUpModel(
                                                name: nameController.text
                                                    .trim(),
                                                email: emailController.text
                                                    .trim(),
                                                phone: mobileController.text
                                                    .trim(),
                                                password: passController.text
                                                    .trim(),
                                              ),
                                            );
                                            if (!context.mounted) return;
                                            if (provider.isSignedUp) {
                                              Navigator.pushReplacement(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) => OtpPage(
                                                    isReset: false,
                                                    phoneNumber:
                                                        mobileController.text,
                                                  ),
                                                ),
                                              );
                                            } else {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    provider.message,
                                                  ),
                                                ),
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
                                          LocalsKeys.authCreateAccountContinue
                                              .tr(),
                                          style: TextStyle(
                                            color: isDark
                                                ? AppColors.primary
                                                : AppColors.onPrimary,
                                            fontSize: AppSizes
                                                .signupButtonFontSize
                                                .sp,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: AppSizes.size16.h),
                      AuthNavigationPrompt(
                        prompt: LocalsKeys.authAlreadyHaveAccount.tr(),
                        action: LocalsKeys.authLogin.tr(),
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginPage(),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: AppSizes.size16.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SignUpHeaderClipper extends CustomClipper<Path> {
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
