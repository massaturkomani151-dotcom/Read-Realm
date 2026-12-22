class PaymentMethodModel {
  final int id;
  final String name;
  final String type;
  final String? lastFourDigits;
  final bool isDefault;

  PaymentMethodModel({
    required this.id,
    required this.name,
    required this.type,
    this.lastFourDigits,
    this.isDefault = false,
  });

  PaymentMethodModel copyWith({bool? isDefault}) {
    return PaymentMethodModel(
      id: id,
      name: name,
      type: type,
      lastFourDigits: lastFourDigits,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}