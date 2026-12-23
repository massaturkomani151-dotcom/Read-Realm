import 'address_model.dart';
import 'payment_method_model.dart';

class SavedInformationData {
  static List<AddressModel> addresses = <AddressModel>[
    AddressModel(
      id: 1,
      fullName: 'Ahmad Ali',
      phone: '0991234567',
      city: 'Damascus',
      street: 'Al Hamra Street',
      details: 'Building 12, Floor 2',
      isDefault: true,
    ),
    AddressModel(
      id: 2,
      fullName: 'Ahmad Ali',
      phone: '0991234567',
      city: 'Damascus',
      street: 'Mezzeh',
      details: 'Near the main park',
      isDefault: false,
    ),
  ];

  static List<PaymentMethodModel> paymentMethods =
  <PaymentMethodModel>[
    PaymentMethodModel(
      id: 1,
      name: 'Cash on Delivery',
      type: 'Cash',
      isDefault: true,
    ),
    PaymentMethodModel(
      id: 2,
      name: 'Visa Card',
      type: 'Card',
      lastFourDigits: '4582',
      isDefault: false,
    ),
  ];
}