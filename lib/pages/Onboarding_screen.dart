import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/pages/login_page.dart';
import 'package:library_system/pages/main_nav_page.dart';
import 'package:library_system/pages/sign_up_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F233C),

        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          "onboarding.welcome".tr(),
          style: TextStyle(
            color: const Color(0xFFFCF9F2),
            fontSize: 20.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                side: const BorderSide(color: Colors.grey),
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                minimumSize: Size(0, 28.h),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => MainNavBarPage()),
                );
              },
              child: Text(
                "common.skip".tr(),
                style: TextStyle(
                  color: const Color(0xFF0F233C),
                  fontSize: 13.sp,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.all(8.r),
              child: Container(
                padding: EdgeInsets.all(14.r),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F233C),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                width: double.infinity,
                height: 280.h,
                child: Column(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16.r),
                        child: Image.asset(
                          "assets/image.png",
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      children: [
                        SizedBox(width: 59.h),

                        Expanded(
                          child: Text(
                            "onboarding.luxury_reading".tr(),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Text(
              "onboarding.title".tr(),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: const Color(0xFF0F233C),
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Text(
                "onboarding.description".tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF0F233C),
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.all(8.r),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: Container(
                      height: 115.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(
                          width: 0.9.w,
                          color: const Color.fromARGB(255, 199, 197, 197),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(8.r),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 30.w,
                              height: 30.w,
                              color: const Color(0xFF7F2833),
                              child: Icon(
                                Icons.delivery_dining_outlined,
                                color: Colors.white,
                                size: 20.sp,
                              ),
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              "onboarding.fast_delivery".tr(),
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 17.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              "onboarding.live_tracking".tr(),
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 10.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Container(
                      height: 115.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(
                          width: 0.9.w,
                          color: const Color.fromARGB(255, 199, 197, 197),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(8.r),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 30.w,
                              height: 30.w,
                              color: const Color(0xFF0F233C),
                              child: Icon(
                                Icons.book,
                                color: Colors.white,
                                size: 20.sp,
                              ),
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              "onboarding.curated_library".tr(),
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 17.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              "onboarding.diverse_books".tr(),
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 10.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.r),
              child: Container(
                width: double.infinity,
                height: 65.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.r),
                  color: const Color(0xFFFFEEDA),
                ),
                child: Padding(
                  padding: EdgeInsets.all(8.r),
                  child: Row(
                    children: [
                      Container(
                        width: 44.w,
                        height: 44.w,
                        color: const Color(0xFF7B5815),
                        child: Icon(
                          Icons.notifications_active_outlined,
                          color: Colors.white,
                          size: 22.sp,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "onboarding.smart_alerts".tr(),
                              style: TextStyle(
                                color: const Color.fromARGB(255, 77, 48, 37),
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              "onboarding.reminders".tr(),
                              style: TextStyle(
                                color: const Color.fromARGB(255, 77, 48, 37),
                                fontSize: 10.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Padding(
              padding: EdgeInsets.all(8.r),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  minimumSize: Size(double.infinity, 50.h),
                  backgroundColor: const Color(0xFF0F233C),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return LoginPage();
                      },
                    ),
                  );
                },
                child: Text(
                  "auth.login".tr(),
                  style: TextStyle(color: Colors.white, fontSize: 16.sp),
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "auth.dont_have_account".tr(),
                  style: TextStyle(fontSize: 13.sp),
                ),
                InkWell(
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
                  child: Text(
                    "auth.sign_up".tr(),
                    style: TextStyle(
                      color: const Color(0xFF7F2833),
                      fontWeight: FontWeight.bold,
                      fontSize: 13.sp,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}
