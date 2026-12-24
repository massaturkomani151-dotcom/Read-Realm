import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/pages/main_nav_page.dart';
import 'package:library_system/pages/otp_page.dart';
import 'package:library_system/pages/sign_up_page.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFCF9F2),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 30.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(15.r),
                child: Image.asset(
                  "assets/screen.png",
                  width: 50.w,
                  height: 50.w,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                "auth.login".tr(),
                style: TextStyle(
                  color: const Color(0xFF0F233C),
                  fontSize: 28.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                "auth.login_welcome".tr(),
                style: TextStyle(
                  color: const Color.fromARGB(255, 94, 91, 91),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 35.h),
              Container(
                width: 330.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: const Color(0xFFE5DEC9),
                    width: 1.5.w,
                  ),
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 16.h,
                  ),
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "auth.mobile_number".tr(),
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16.sp,
                          ),
                        ),
                        SizedBox(height: 5.h),
                        TextFormField(
                          controller: mobileController,
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return "validation.enter_mobile".tr();
                            }
                            if (val.length < 8) {
                              return "validation.phone_8_digits".tr();
                            }
                            return null;
                          },
                          style: TextStyle(fontSize: 14.sp),
                          keyboardType: TextInputType.phone,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(8),
                          ],
                          decoration: InputDecoration(
                            prefixText: "+963 09",
                            prefixStyle: TextStyle(
                              color: Colors.black,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            hintText: "XXXXXXXX",
                            hintStyle: TextStyle(
                              color: const Color(0xFF6E6A63),
                              fontSize: 14.sp,
                            ),
                            filled: true,
                            fillColor: const Color(0xFFF3EFE6),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                              vertical: 14.h,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide(
                                color: const Color(0xFFE0D9CC),
                                width: 1.w,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide(
                                color: const Color(0xFFE0D9CC),
                                width: 1.5.w,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 12.h),

                        Text(
                          "auth.password".tr(),
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16.sp,
                          ),
                        ),
                        SizedBox(height: 5.h),

                        TextFormField(
                          controller: passController,
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return "validation.enter_password".tr();
                            }
                            return null;
                          },
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(8),
                          ],
                          style: TextStyle(fontSize: 14.sp),
                          obscureText: true,
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                              color: const Color(0xFF6E6A63),
                              fontSize: 14.sp,
                            ),
                            filled: true,
                            hintText: "••••••••",
                            fillColor: const Color(0xFFF3EFE6),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                              vertical: 14.h,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide(
                                color: const Color(0xFFE0D9CC),
                                width: 1.w,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide(
                                color: const Color(0xFFE0D9CC),
                                width: 1.5.w,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8.h),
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
                              "auth.forgot_password".tr(),
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: const Color(0xFF7F2833),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),

                        SizedBox(height: 24.h),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            minimumSize: Size(double.infinity, 50.h),
                            backgroundColor: const Color(0xFF0F233C),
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
                            "auth.enter_library".tr(),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 25.h),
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
                      "auth.create_account".tr(),
                      style: TextStyle(
                        color: const Color(0xFF7F2833),
                        fontWeight: FontWeight.bold,
                        fontSize: 13.sp,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
