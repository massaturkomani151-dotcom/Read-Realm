import 'package:flutter/widgets.dart';

class ProfileProvider extends ChangeNotifier {
  String fullName = 'sara Al-Ahmad';
  String mobilePhone = "0944812309";
  void UpdeteProfile({required String newFullName, required String newMobile}) {
    fullName = newFullName;
    mobilePhone = newMobile;
    notifyListeners();
  }
}
