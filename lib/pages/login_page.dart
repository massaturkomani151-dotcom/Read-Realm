import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/constants/app_assets.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/models/login_model.dart';
import 'package:library_system/pages/forgot_password_page.dart';
import 'package:library_system/pages/main_nav_page.dart';
import 'package:library_system/pages/sign_up_page.dart';
import 'package:library_system/providers/auth_provider.dart';
import 'package:library_system/widgets/auth_from_field.dart';
import 'package:library_system/widgets/auth_navigation_prompt.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isPasswordHidden = true;

  @override
  void dispose() {
    mobileController.dispose();
    passController.dispose();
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
            clipper: AuthHeaderClipper(),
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
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.horizontalPadding.w,
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: AppSizes.size10.h),
                      Text(
                        LocalsKeys.authLogin.tr(),
                        style: TextStyle(
                          color: isDark
                              ? AppColors.background
                              : AppColors.onSurface,
                          fontSize: AppSizes.size28.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: AppSizes.size6.h),
                      Text(
                        LocalsKeys.authLoginWelcome.tr(),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isDark
                              ? AppColors.cream.withOpacity(0.8)
                              : AppColors.grey2,
                          fontSize: AppSizes.size13.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: AppSizes.size28.h),
                      Container(
                        width: AppSizes.loginFormWidth.w,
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
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSizes.loginFormHorizontalPadding.w,
                            vertical: AppSizes.loginFormVerticalPadding.h,
                          ),
                          child: Form(
                            key: formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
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
                                SizedBox(height: AppSizes.loginFieldSpacing.h),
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
                                SizedBox(
                                  height: AppSizes.loginForgotPasswordSpacing.h,
                                ),
                                Align(
                                  alignment: AlignmentDirectional.centerEnd,
                                  child: InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ForgotPasswordPage(),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      LocalsKeys.authForgotPassword.tr(),
                                      style: TextStyle(
                                        fontSize: AppSizes
                                            .loginForgotPasswordFontSize
                                            .sp,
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
                                  onPressed: authProvider.isloading
                                      ? null
                                      : () async {
                                          if (formKey.currentState
                                                  ?.validate() ??
                                              false) {
                                            await authProvider.login(
                                              loginInfo: LoginModel(
                                                phone: mobileController.text,
                                                password: passController.text,
                                              ),
                                            );
                                            if (!context.mounted) return;
                                            if (authProvider.islogin) {
                                              Navigator.pushReplacement(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      MainNavBarPage(),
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
                                          LocalsKeys.authEnterLibrary.tr(),
                                          style: TextStyle(
                                            color: isDark
                                                ? AppColors.primary
                                                : AppColors.onPrimary,
                                            fontSize:
                                                AppSizes.loginButtonFontSize.sp,
                                            fontWeight: FontWeight.w600,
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
                              builder: (context) => const SignUpPage(),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: AppSizes.loginBottomSpacing.h),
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

class AuthHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 18);
    path.quadraticBezierTo(
      size.width * 0.5,
      size.height + 8,
      size.width,
      size.height - 18,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
