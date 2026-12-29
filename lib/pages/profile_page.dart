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
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final themeProvider = context.watch<ThemeProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        toolbarHeight: AppSizes.size85.h,
        title: Padding(
          padding: EdgeInsets.symmetric(vertical: AppSizes.size12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  AppLogo(),
                  SizedBox(width: AppSizes.size10.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        LocalsKeys.profileAccount.tr(),
                        style: TextStyle(
                          color: isDark
                              ? AppColors.background
                              : AppColors.grey2,
                          fontSize: AppSizes.size12.sp,
                        ),
                      ),
                      Text(
                        LocalsKeys.appName.tr(),
                        style: TextStyle(
                          color: colors.onSurface,
                          fontWeight: FontWeight.bold,
                          fontSize: AppSizes.size15.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(5),
                child: Row(
                  children: [
                    IconButton(
                      icon: Badge(
                        smallSize: AppSizes.size8.r,
                        child: Icon(
                          Icons.notifications_none,
                          color: colors.onSurface,
                          size: AppSizes.size24.sp,
                        ),
                      ),
                      onPressed: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder: (context) => const NotificationsPage(),
                        //   ),
                        // );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSizes.size12.r),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(AppSizes.size16.r),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.onPrimary,
                borderRadius: BorderRadius.circular(AppSizes.size16.r),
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
                      Column(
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
                                  ? AppColors.background
                                  : AppColors.grey2,
                              fontSize: AppSizes.size14.sp,
                            ),
                          ),
                        ],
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
                            );
                            //.then((_) => setState(() {}));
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
                          icon: Icons.credit_card,
                          label: LocalsKeys.profileAddressesPayment.tr(),
                          labelFontSize: AppSizes.size11,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: AppSizes.size16.h),
            Container(
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.onPrimary,
                border: isDark
                    ? Border.all(color: AppColors.darkOutline)
                    : null,
              ),
            ),
            Column(
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.language,
                      color: isDark ? AppColors.gold : AppColors.primary,
                      size: AppSizes.size22.sp,
                    ),
                    SizedBox(width: AppSizes.size10.w),
                    Text(
                      context.locale.languageCode == 'ar' ? 'عربي' : 'English',
                      style: TextStyle(
                        color: colors.onSurface,
                        fontWeight: FontWeight.w600,
                        fontSize: AppSizes.size14.sp,
                      ),
                    ),
                    Spacer(),
                    Switch(
                      value: context.locale.languageCode == 'en',
                      activeTrackColor: isDark
                          ? AppColors.gold
                          : AppColors.primary,
                      inactiveThumbColor: AppColors.onPrimary,
                      inactiveTrackColor: AppColors.outline,
                      onChanged: (value) {
                        if (context.locale.languageCode == 'en') {
                          context.setLocale(Locale('ar'));
                        } else {
                          context.setLocale(Locale('en'));
                        }
                      },
                    ),
                  ],
                ),

                Divider(
                  color: isDark ? AppColors.darkOutline : AppColors.cream,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(
                      themeProvider.isDarkTheme
                          ? Icons.dark_mode_rounded
                          : Icons.light_mode_rounded,
                      color: isDark ? AppColors.gold : AppColors.primary,
                      size: AppSizes.size22.sp,
                    ),
                    // SizedBox(width: AppSizes.size250.w),
                    Switch(
                      value: themeProvider.isDarkTheme,
                      activeThumbColor: AppColors.onPrimary,
                      activeTrackColor: isDark
                          ? AppColors.gold
                          : AppColors.primary,
                      inactiveThumbColor: AppColors.onPrimary,
                      inactiveTrackColor: AppColors.outline,
                      onChanged: (value) {
                        context.read<ThemeProvider>().toggleTheme();
                      },
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: AppSizes.size250.h),

            SizedBox(
              width: double.infinity,
              height: AppSizes.size48.h,
              child: ElevatedButton.icon(
                onPressed: context.watch<AuthProvider>().isloading
                    ? null
                    : () async {
                        final authProvider = context.read<AuthProvider>();
                        await authProvider.logout();
                        if (authProvider.isLoggedOut) {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginPage(),
                            ),
                            ((route) {
                              return false;
                            }),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(authProvider.message)),
                          );
                        }
                      },
                icon: Icon(
                  Icons.logout,
                  color: const Color(0xFFB71C1C),
                  size: AppSizes.size20.sp,
                ),
                label: Text(
                  LocalsKeys.authLogout.tr(),
                  style: TextStyle(
                    color: const Color(0xFFB71C1C),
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
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
