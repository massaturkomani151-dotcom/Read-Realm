import 'package:flutter/material.dart';
import 'package:library_system/models/login_model.dart';
import 'package:library_system/models/reset_password_model.dart';
import 'package:library_system/models/sign_up_model.dart';
import 'package:library_system/models/verify_account_model.dart';
import 'package:library_system/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthService authService = AuthService();
  bool islogin = false;
  bool isloading = false;
  String message = "";
bool isSignedUp = false;
    bool isPasswordReset = false;

  Future<void> login({ required LoginModel loginInfo}) async {
    isloading = true;
    notifyListeners();
    bool isloginResult = await authService.login(loginInfo: loginInfo);

    if (isloginResult) {
      islogin = true;
      message = "";
    } else {
      islogin = false;
      message =
          "Login failed. Please check your phone and password and try again";
    }

    isloading = false;
    notifyListeners();
  }

  Future<void> signUp({required SignUpModel signUpInfo}) async {
    isloading = true;
    notifyListeners();

    bool isSignUpResult = await authService.signUp(signUpInfo: signUpInfo);

    if (isSignUpResult) {
      isSignedUp = true;
      message = "";
    } else {
      isSignedUp = false;
      message = "Sign up failed. Please check your data and try again";
    }

    isloading = false;
    notifyListeners();
  }
  Future<void> resetPassword({required ResetPasswordModel resetInfo}) async {
    isloading = true;
    notifyListeners();

    bool result = await authService.resetPassword(resetInfo: resetInfo);

    if (result) {
      isPasswordReset = true;
      message = "";
    } else {
      isPasswordReset = false;
      message = "Password reset failed. Please check your phone number and verification code";
    }

    isloading = false;
    notifyListeners();
  }

bool isVerified = false;

  Future<void> verifyAccount({required VerifyAccountModel verifyInfo}) async {
    isloading = true;
    notifyListeners();

    bool isVerifyResult = await authService.verifyAccount(
      verifyInfo: verifyInfo,
    );

    if (isVerifyResult) {
      isVerified = true;
      message = "";
    } else {
      isVerified = false;
      message = "Verification failed. Invalid or expired code";
    }

    isloading = false;
    notifyListeners();
  }

  bool isLoggedOut = false;

  Future<void> logout() async {
    isloading = true;
    notifyListeners();

    bool result = await authService.logout();

    if (result) {
      isLoggedOut = true;
      islogin = false;
      message = "";
    } else {
      isLoggedOut = false;
      message = "Logout failed. Please try again";
    }

    isloading = false;
    notifyListeners();
  }
    bool isCodeSent = false;

  Future<void> forgotPassword({required String phone}) async {
    isloading = true;
    notifyListeners();

    bool result = await authService.forgotPassword(phone: phone);

    if (result) {
      isCodeSent = true;
      message = "Verification code sent! Please check your messages";
    } else {
      isCodeSent = false;
      message = "Phone number not found or failed to send code";
    }

    isloading = false;
    notifyListeners();
  }


}
