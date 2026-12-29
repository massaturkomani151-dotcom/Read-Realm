// ignore_for_file: public_member_api_docs, sort_constructors_first

class SignUpModel {
  String name;
  String email;
  String phone;
  String password;
  SignUpModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
  });

  SignUpModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? password,
  }) {
    return SignUpModel(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
    };
  }

  factory SignUpModel.fromMap(Map<String, dynamic> map) {
    return SignUpModel(
      name: map['name'] as String,
      email: map['email'] as String,
      phone: map['phone'] as String,
      password: map['password'] as String,
    );
  }
}
