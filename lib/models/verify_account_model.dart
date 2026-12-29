class VerifyAccountModel {
  String phone;
  String code;

  VerifyAccountModel({
    required this.phone,
    required this.code,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'phone': phone,
      'code': code,
    };
  }
}
