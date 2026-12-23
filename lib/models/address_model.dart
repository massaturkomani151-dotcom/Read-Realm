class AddressModel {
  final int id;
  final String fullName;
  final String phone;
  final String city;
  final String street;
  final String details;
  final bool isDefault;

  AddressModel({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.city,
    required this.street,
    required this.details,
    this.isDefault = false,
  });

  AddressModel copyWith({bool? isDefault}) {
    return AddressModel(
      id: id,
      fullName: fullName,
      phone: phone,
      city: city,
      street: street,
      details: details,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}