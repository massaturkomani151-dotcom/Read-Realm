import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/lib/core/constant/colors.dart';
import 'package:library_system/lib/pages/Onboarding_screen.dart';


class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return const OnboardingScreen();
            // return storage.getString("token")==null ? OnboardingScreen() :HomePage();
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.primary,
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 150.w,
                height: 150.w,
                padding: EdgeInsets.all(3.r),
                decoration: BoxDecoration(
       color: AppColors.primary,
                  borderRadius: BorderRadius.circular(24.r),
                  border: Border.all(
                    width: 1.5.w,
                    color: AppColors.border
                  ),
                  boxShadow: [
                    BoxShadow(blurRadius: 15.r, offset: Offset(0, 8.h)),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: Image.asset("assets/screen.png", fit: BoxFit.cover),
                ),
              ),
              SizedBox(height: 24.h),
              Text(
                "Read Realm",
                style: TextStyle(
                  color: AppColors.surface,
                  fontSize: 40.sp,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
              SizedBox(height: 10.h),
              Container(
                width: 100.w,
                height: 3.h,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(1.r),
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                "Your premier library, anytime",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.white1,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                "Rent print books with just a tap",
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.grey, fontSize: 10.sp),
              ),
    
              SizedBox(height: 30.h),
              SizedBox(
                width: 30.w,
                height: 30.w,
                child: CircularProgressIndicator(
                  color: AppColors.gold,
                  strokeWidth: 3.w,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
