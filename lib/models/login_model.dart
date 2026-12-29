// ignore_for_file: public_member_api_docs, sort_constructors_first

class LoginModel {
  String phone;
  String password;
  LoginModel({required this.phone, required this.password});

  LoginModel copyWith({String? phone, String? password}) {
    return LoginModel(
      phone: phone ?? this.phone,
      password: password ?? this.password,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'phone': phone, 'password': password};
  }

  factory LoginModel.fromMap(Map<String, dynamic> map) {
    return LoginModel(
      phone: map['phone'] as String,
      password: map['password'] as String,
    );
  }
}
