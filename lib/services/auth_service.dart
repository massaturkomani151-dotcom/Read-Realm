import 'package:dio/dio.dart';
import 'package:library_system/core/constants/api_constants.dart';
import 'package:library_system/main.dart';
import 'package:library_system/models/login_model.dart';
import 'package:library_system/models/reset_password_model.dart';
import 'package:library_system/models/sign_up_model.dart';
import 'package:library_system/models/verify_account_model.dart';

class AuthService {
  Dio dio = Dio();
  Future<bool> login({required LoginModel loginInfo}) async {
    try {
      Response response = await dio.post(
        ApiConstants.login,
        data: loginInfo.toMap(),
        options: Options(
          headers: {
            "Content-Type": "application/json",

            "Accept": "application/json",
          },
        ),
      );
      print(response.data);
      if (response.statusCode == 200) {
        await storage.setString("token", response.data["token"]);
        return true;
      } else {
        return false;
      }
    }
    // catch (e) {
    //   print(e);
    //   return false;
    // }
    on DioException catch (e) {
      print(e.response?.data);
      return false;
    }
  }

  Future<bool> signUp({required SignUpModel signUpInfo}) async {
    try {
      Response response = await dio.post(
        ApiConstants.register,
        data: signUpInfo.toMap(),
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
          },
        ),
      );
      print(response.data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      print(e.response?.data);
      return false;
    }
  }

  Future<bool> forgotPassword({required String phone}) async {
    try {
      Response response = await dio.post(
        ApiConstants.forgotPassword,
        data: {'phone': phone},
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
          },
        ),
      );
      print(response.data);
      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      print(e.response?.data);
      return false;
    }
  }

  Future<bool> resetPassword({required ResetPasswordModel resetInfo}) async {
    try {
      Response response = await dio.post(
        ApiConstants.resetPassword,
        data: resetInfo.toMap(),
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
          },
        ),
      );
      print(response.data);
      if (response.statusCode == 200) {
        await storage.setString("token", response.data["token"]);
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> verifyAccount({required VerifyAccountModel verifyInfo}) async {
    try {
      Response response = await dio.post(
        ApiConstants.verifyAccount,
        data: verifyInfo.toMap(),
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
          },
        ),
      );
      //print(response.data);
      if (response.statusCode == 200) {
                    await storage.setString("token", response.data["token"]);

      //  print("OTP TOKEN: $token");
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> logout() async {
    try {
      String? token = storage.getString("token");
      Response response = await dio.post(
        ApiConstants.logout,
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );
      print(response.data);
      if (response.statusCode == 200) {
        await storage.remove("token");
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      print(e.response?.data);
      await storage.remove("token");
      return true;
    }
  }
}
