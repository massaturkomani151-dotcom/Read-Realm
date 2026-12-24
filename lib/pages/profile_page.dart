import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/pages/addresses_paymrnt_page.dart';
import 'package:library_system/pages/edit_profile.dart';
import 'package:library_system/pages/login_page.dart';
import 'package:library_system/pages/natifications_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfilePage> {
  final firstNameController = TextEditingController(text: "sara Al-Ahmad");
  final phoneController = TextEditingController(text: '0944812309');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F4EE),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(6.r),
                  decoration: BoxDecoration(
                    // color: const Color(0xFF141E2B),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Image.asset("assets/screen.png", width: 30.sp),
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'profile.profile_account'.tr(),
                      style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                    ),
                    Text(
                      'Read Realm',
                      style: TextStyle(
                        color: const Color(0xFF141E2B),
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                IconButton(
                  icon: Badge(
                    smallSize: 8.r,
                    child: Icon(
                      Icons.notifications_none,
                      color: const Color(0xFF141E2B),
                      size: 24.sp,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const NatificationsPage(),
                      ),
                    );
                  },
                ),
                Row(
                  children: [
                    Text(
                      context.locale.languageCode == 'ar' ? 'عربي' : 'English',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 12.sp,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Switch(
                      value: context.locale.languageCode == 'en',
                      activeThumbColor: AppColors.onPrimary,
                      activeTrackColor: AppColors.primary,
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
              ],
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 28.r,
                        backgroundColor: const Color(0xFF141E2B),
                        child: Text(
                          firstNameController.text.isNotEmpty
                              ? firstNameController.text[0].toUpperCase()
                              : ' ',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(width: 14.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${firstNameController.text}',
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF141E2B),
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            phoneController.text,
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EditProfile(
                                  firstNameController: firstNameController,

                                  phoneController: phoneController,
                                ),
                              ),
                            );
                            //.then((_) => setState(() {}));
                          },
                          icon: Icon(
                            Icons.edit_outlined,
                            size: 18.sp,
                            color: const Color(0xFF141E2B),
                          ),
                          label: Text(
                            'profile.edit_profile'.tr(),
                            style: TextStyle(
                              color: const Color(0xFF141E2B),
                              fontSize: 12.sp,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFEBE7DD),
                            elevation: 0,
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AddressesPaymrntPage(),
                              ),
                            );
                          },
                          icon: Icon(
                            Icons.credit_card,
                            size: 18.sp,
                            color: const Color(0xFF141E2B),
                          ),
                          label: Text(
                            'profile.addresses_payment'.tr(),
                            style: TextStyle(
                              color: const Color(0xFF141E2B),
                              fontSize: 11.sp,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFEBE7DD),
                            elevation: 0,
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 310.h),
            SizedBox(
              width: double.infinity,
              height: 48.h,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                  );
                },
                icon: Icon(
                  Icons.logout,
                  color: const Color(0xFFB71C1C),
                  size: 20.sp,
                ),
                label: Text(
                  'auth.logout'.tr(),
                  style: TextStyle(
                    color: const Color(0xFFB71C1C),
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFBE4E4),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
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
