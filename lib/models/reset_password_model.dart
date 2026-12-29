// ignore_for_file: public_member_api_docs, sort_constructors_first

class ResetPasswordModel {
String phone;
  String code;
  String password;
  String password_confirmation;
  ResetPasswordModel({
    required this.phone,
    required this.code,
    required this.password,
    required this.password_confirmation,
  });



  ResetPasswordModel copyWith({
    String? phone,
    String? code,
    String? password,
    String? password_confirmation,
  }) {
    return ResetPasswordModel(
      phone: phone ?? this.phone,
      code: code ?? this.code,
      password: password ?? this.password,
      password_confirmation: password_confirmation ?? this.password_confirmation,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'phone': phone,
      'code': code,
      'password': password,
      'password_confirmation': password_confirmation,
    };
  }

  factory ResetPasswordModel.fromMap(Map<String, dynamic> map) {
    return ResetPasswordModel(
      phone: map['phone'] as String,
      code: map['code'] as String,
      password: map['password'] as String,
      password_confirmation: map['password_confirmation'] as String,
    );
  }

 
}
