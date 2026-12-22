import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/lib/core/constant/colors.dart';
import 'package:library_system/lib/pages/login_page.dart';
import 'package:library_system/lib/pages/otp_page.dart';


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
    return Scaffold(
      backgroundColor: AppColors.surface,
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
                "Sign Up",
                style: TextStyle(
                  color:AppColors.primary,
                  fontSize: 28.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                "Create your account to start borrowing books",
                style: TextStyle(
                  color: AppColors.grey2,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 10.h),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                decoration: BoxDecoration(
                  color:AppColors.white2,
                  border: Border.all(
                    color: AppColors.cream,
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
                          "Full Name",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16.sp,
                          ),
                        ),
                        SizedBox(height: 5.h),
                        TextFormField(
                          controller: nameController,
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) {
                              return "Please enter your name";
                            }
                            return null;
                          },
                          style: TextStyle(fontSize: 14.sp),
                          decoration: InputDecoration(
                            hintText: "e.g., Sara Al-Ahmad",
                            fillColor: AppColors.offWhite,
                            hintStyle: TextStyle(
                              color: AppColors.earthy,
                              fontSize: 14.sp,
                            ),
                            filled: true,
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

                        SizedBox(height: 12.h),
                        Text(
                          "Email",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16.sp,
                          ),
                        ),
                        SizedBox(height: 5.h),
                        TextFormField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (String? value) {
                            final RegExp emailValid = RegExp(
                              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                            );
                            if (value == null || value.isEmpty) {
                              return "Email field is empty";
                            } else if (!emailValid.hasMatch(value)) {
                              return "Please enter a valid email, example: email@email.com";
                            }
                            return null;
                          },
                          style: TextStyle(fontSize: 14.sp),
                          decoration: InputDecoration(
                            hintText: "e.g., sara@email.com",
                            fillColor: AppColors.offWhite,
                            hintStyle: TextStyle(
                              color: AppColors.earthy,
                              fontSize: 14.sp,
                            ),
                            filled: true,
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
                        SizedBox(height: 12.h),

                        Text(
                          "Mobile Number",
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
                              return "Please enter mobile number";
                            }
                            if (val.length < 8) {
                              return "Number must be 8 digits";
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
                              color: AppColors.black,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            hintText: "XXXXXXXX",
                            hintStyle: TextStyle(
                              color: AppColors.earthy,
                              fontSize: 14.sp,
                            ),
                            filled: true,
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

                        SizedBox(height: 12.h),
                        Text(
                          "Password",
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
                              return "Please enter password";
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
                              color: AppColors.earthy,
                              fontSize: 14.sp,
                            ),
                            filled: true,
                            hintText: "••••••••",
                            fillColor:AppColors.offWhite,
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

                        SizedBox(height: 12.h),
                        Text(
                          "Confirm Password",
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
                              return "Please confirm your password";
                            }
                            if (val != passController.text) {
                              return "Passwords do not match";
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

                        SizedBox(height: 30.h),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            minimumSize: Size(double.infinity, 50.h),
                            backgroundColor: AppColors.primary,
                          ),
                          onPressed: () {
                            if (formKey.currentState?.validate() ?? false) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return OtpPage(
                                      //   phoneNumber:mobileController.text,
                                    );
                                  },
                                ),
                              );
                            }
                          },
                          child: Text(
                            "Create Account & Continue",
                            style: TextStyle(
                              color: AppColors.white2,
                              fontSize: 15.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account?",
                    style: TextStyle(fontSize: 13.sp),
                  ),
                  InkWell(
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
                    child: Text(
                      " Login",
                      style: TextStyle(
                        color: AppColors.secondary,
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
