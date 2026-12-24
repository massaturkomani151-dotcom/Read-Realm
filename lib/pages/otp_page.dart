import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/pages/main_nav_page.dart';

import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';

class OtpPage extends StatelessWidget {
  final TextEditingController newPassController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final bool isReset;
  OtpPage({super.key, this.isReset = false});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F2),
      // appBar: AppBar(
      // backgroundColor: Colors.transparent,
      //iconTheme: const IconThemeData(color: Color(0xFF0F233C)),
      //),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isReset)
              Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "auth.reset_password.tr()".tr(),
                      style: TextStyle(
                        color: const Color(0xFF0F233C),
                        fontSize: 28.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    //  SizedBox(height: 25.h),
                    // const Divider(color: Color(0xFFE5DEC9)),
                    SizedBox(height: 15.h),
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
                      "auth.new_password".tr(),
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                        color: const Color(0xFF0F233C),
                      ),
                    ),
                    SizedBox(height: 5.h),
                    TextFormField(
                      controller: newPassController,
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return "validation.enter_new_password".tr();
                        }
                        return null;
                      },
                      obscureText: true,
                      inputFormatters: [LengthLimitingTextInputFormatter(8)],
                      style: TextStyle(fontSize: 14.sp),
                      decoration: InputDecoration(
                        hintText: "••••••••",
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
                      "auth.confirm_password".tr(),
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    TextFormField(
                      controller: passwordController,
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return "validation.confirm_password".tr();
                        }
                        if (val != newPassController.text) {
                          return "validation.passwords_not_match".tr();
                        }
                        return null;
                      },
                      inputFormatters: [LengthLimitingTextInputFormatter(8)],
                      style: TextStyle(fontSize: 14.sp),
                      obscureText: true,
                      decoration: InputDecoration(
                        hintStyle: TextStyle(
                          color: AppColors.earthy,
                          fontSize: 14.sp,
                        ),
                        filled: true,
                        hintText: "••••••••",
                        fillColor: AppColors.offWhite,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 14.h,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide(
                            color: AppColors.putty,
                            width: 1.w,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide(
                            color: AppColors.putty,
                            width: 1.5.w,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            SizedBox(height: 10.h),
            SizedBox(height: 25.h),
            const Divider(color: Color(0xFFE5DEC9)),
            SizedBox(height: 15.h),

            Text(
              "auth.enter_verification_code".tr(),
              style: TextStyle(
                color: const Color(0xFF0F233C),
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30.h),
            OTPTextField(
              length: 4,
              width: MediaQuery.of(context).size.width,
              fieldWidth: 55.w,
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              textFieldAlignment: MainAxisAlignment.spaceAround,
              fieldStyle: FieldStyle.box,
              otpFieldStyle: OtpFieldStyle(
                backgroundColor: const Color(0xFFF3EFE6),
                borderColor: const Color(0xFFE0D9CC),
                focusBorderColor: const Color(0xFF0F233C),
              ),
              onCompleted: (pin) {
                if (!isReset) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => MainNavBarPage()),
                  );
                }
              },
            ),

            SizedBox(height: 30.h),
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
                    MaterialPageRoute(builder: (context) => MainNavBarPage()),
                  );
                }
              },
              child: Text(
                "auth.verify".tr(),
                style: TextStyle(color: Colors.white, fontSize: 15.sp),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
