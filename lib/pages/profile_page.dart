import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/providers/theme_provider.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/pages/addresses_payment_page.dart';
import 'package:library_system/pages/edit_profile.dart';
import 'package:library_system/pages/login_page.dart';
import 'package:library_system/pages/notifications_page.dart';
import 'package:library_system/providers/auth_provider.dart';
import 'package:library_system/widgets/app_logo.dart';
import 'package:library_system/widgets/profile_action_button.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfilePage> {
  final fullNameController = TextEditingController(text: "sara Al-Ahmad");
  final phoneController = TextEditingController(text: '0944812309');

  @override
  void dispose() {
    fullNameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final bool isAr = context.locale.languageCode == 'ar';
    final themeProvider = context.watch<ThemeProvider>();
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        toolbarHeight: AppSizes.size80.h,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const AppLogo(),
                SizedBox(width: AppSizes.size10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      LocalsKeys.profileAccount.tr(),
                      style: TextStyle(
                        color: isDark ? AppColors.cream : AppColors.grey2,
                        fontSize: AppSizes.size12.sp,
                      ),
                    ),
                    Text(
                      LocalsKeys.appName.tr(),
                      style: TextStyle(
                        color: colors.onSurface,
                        fontWeight: FontWeight.bold,
                        fontSize: AppSizes.size16.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.whiteSurface,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDark ? AppColors.darkOutline : AppColors.cream,
                ),
              ),
              child: IconButton(
                icon: Badge(
                  smallSize: AppSizes.size8.r,
                  child: Icon(
                    Icons.notifications_none_rounded,
                    color: colors.onSurface,
                    size: AppSizes.size22.sp,
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return NotificationsPage();
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.size16.w,
          vertical: AppSizes.size8.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(AppSizes.size16.r),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.whiteSurface,
                borderRadius: BorderRadius.circular(AppSizes.size16.r),
                border: Border.all(
                  color: isDark ? AppColors.darkOutline : AppColors.cream,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: AppSizes.size28.r,
                        backgroundColor: isDark
                            ? AppColors.gold
                            : AppColors.primary,
                        child: Text(
                          fullNameController.text.isNotEmpty
                              ? fullNameController.text[0].toUpperCase()
                              : ' ',
                          style: TextStyle(
                            color: isDark
                                ? AppColors.primary
                                : AppColors.onPrimary,
                            fontSize: AppSizes.size22.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(width: AppSizes.size14.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              fullNameController.text,
                              style: TextStyle(
                                fontSize: AppSizes.size18.sp,
                                fontWeight: FontWeight.bold,
                                color: colors.onSurface,
                              ),
                            ),
                            SizedBox(height: AppSizes.size4.h),
                            Text(
                              phoneController.text,
                              style: TextStyle(
                                color: isDark
                                    ? AppColors.cream
                                    : AppColors.grey2,
                                fontSize: AppSizes.size13.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSizes.size16.h),
                  Row(
                    children: [
                      Expanded(
                        child: ProfileActionButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EditProfile(
                                  firstNameController: fullNameController,
                                  phoneController: phoneController,
                                ),
                              ),
                            ).then((_) => setState(() {}));
                          },
                          icon: Icons.edit_outlined,
                          label: LocalsKeys.profileEditProfile.tr(),
                          labelFontSize: AppSizes.size12,
                        ),
                      ),
                      SizedBox(width: AppSizes.size10.w),
                      Expanded(
                        child: ProfileActionButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AddressesPaymentPage(),
                              ),
                            );
                          },
                          icon: Icons.credit_card_outlined,
                          label: LocalsKeys.profileAddressesPayment.tr(),
                          labelFontSize: AppSizes.size11,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: AppSizes.size20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSizes.size4.w),
              child: Text(
                isAr ? 'إعدادات التطبيق' : 'App Preferences',
                style: TextStyle(
                  fontSize: AppSizes.size13.sp,
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppColors.cream : AppColors.earthy,
                ),
              ),
            ),
            SizedBox(height: AppSizes.size8.h),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.size16.w,
                vertical: AppSizes.size8.h,
              ),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.whiteSurface,
                borderRadius: BorderRadius.circular(AppSizes.size16.r),
                border: Border.all(
                  color: isDark ? AppColors.darkOutline : AppColors.cream,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(AppSizes.size8.r),
                        decoration: BoxDecoration(
                          color: (isDark ? AppColors.gold : AppColors.primary)
                              .withOpacity(0.1),
                          borderRadius: BorderRadius.circular(
                            AppSizes.size10.r,
                          ),
                        ),
                        child: Icon(
                          Icons.language_rounded,
                          color: isDark ? AppColors.gold : AppColors.primary,
                          size: AppSizes.size20.sp,
                        ),
                      ),
                      SizedBox(width: AppSizes.size12.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isAr ? 'لغة التطبيق' : 'App Language',
                            style: TextStyle(
                              color: colors.onSurface,
                              fontWeight: FontWeight.w600,
                              fontSize: AppSizes.size14.sp,
                            ),
                          ),
                          Text(
                            isAr ? 'العربية' : 'English',
                            style: TextStyle(
                              color: isDark ? AppColors.cream : AppColors.grey2,
                              fontSize: AppSizes.size12.sp,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Switch(
                        value: !isAr,
                        activeThumbColor: AppColors.onPrimary,
                        activeTrackColor: isDark
                            ? AppColors.gold
                            : AppColors.primary,
                        inactiveThumbColor: AppColors.onPrimary,
                        inactiveTrackColor: AppColors.outline,
                        onChanged: (value) {
                          if (isAr) {
                            context.setLocale(const Locale('en'));
                          } else {
                            context.setLocale(const Locale('ar'));
                          }
                        },
                      ),
                    ],
                  ),
                  Divider(
                    color: isDark ? AppColors.darkOutline : AppColors.cream,
                    height: AppSizes.size16.h,
                  ),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(AppSizes.size8.r),
                        decoration: BoxDecoration(
                          color: (isDark ? AppColors.gold : AppColors.primary)
                              .withOpacity(0.1),
                          borderRadius: BorderRadius.circular(
                            AppSizes.size10.r,
                          ),
                        ),
                        child: Icon(
                          themeProvider.isDarkTheme
                              ? Icons.dark_mode_rounded
                              : Icons.light_mode_rounded,
                          color: isDark ? AppColors.gold : AppColors.primary,
                          size: AppSizes.size20.sp,
                        ),
                      ),
                      SizedBox(width: AppSizes.size12.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isAr ? 'المظهر' : 'Appearance',
                            style: TextStyle(
                              color: colors.onSurface,
                              fontWeight: FontWeight.w600,
                              fontSize: AppSizes.size14.sp,
                            ),
                          ),
                          Text(
                            themeProvider.isDarkTheme
                                ? (isAr ? 'الوضع الليلي' : 'Dark Mode')
                                : (isAr ? 'الوضع النهاري' : 'Light Mode'),
                            style: TextStyle(
                              color: isDark ? AppColors.cream : AppColors.grey2,
                              fontSize: AppSizes.size12.sp,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Switch(
                        value: themeProvider.isDarkTheme,
                        activeThumbColor: AppColors.onPrimary,
                        activeTrackColor: isDark
                            ? AppColors.gold
                            : AppColors.primary,
                        inactiveThumbColor: AppColors.onPrimary,
                        inactiveTrackColor: AppColors.outline,
                        onChanged: (value) {
                          themeProvider.toggleTheme();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: AppSizes.size48.h,
              child: ElevatedButton.icon(
                onPressed: authProvider.isloading
                    ? null
                    : () async {
                        await authProvider.logout();
                        if (!context.mounted) return;
                        if (authProvider.isLoggedOut) {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginPage(),
                            ),
                            (route) => false,
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(authProvider.message)),
                          );
                        }
                      },
                icon: authProvider.isloading
                    ? SizedBox(
                        width: AppSizes.size18.w,
                        height: AppSizes.size18.w,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.error,
                        ),
                      )
                    : Icon(
                        Icons.logout_rounded,
                        color: AppColors.error,
                        size: AppSizes.size20.sp,
                      ),
                label: Text(
                  LocalsKeys.authLogout.tr(),
                  style: TextStyle(
                    color: AppColors.error,
                    fontWeight: FontWeight.bold,
                    fontSize: AppSizes.size14.sp,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark
                      ? AppColors.darkSurface
                      : AppColors.logoutBackground,
                  elevation: AppSizes.size0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.size12.r),
                    side: BorderSide(color: AppColors.error.withOpacity(0.2)),
                  ),
                ),
              ),
            ),
            SizedBox(height: 95.h),
          ],
        ),
      ),
    );
  }
}
