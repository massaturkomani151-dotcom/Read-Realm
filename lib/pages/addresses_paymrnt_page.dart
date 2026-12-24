import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/models/address_model.dart';
import 'package:library_system/models/payment_method_model.dart';
import 'package:library_system/models/saved_information_model.dart';

class AddressesPaymrntPage extends StatefulWidget {
  const AddressesPaymrntPage({super.key});

  @override
  State<AddressesPaymrntPage> createState() => _AddressesPaymrntPageState();
}

class _AddressesPaymrntPageState extends State<AddressesPaymrntPage> {
  late List<AddressModel> addresses;
late List<PaymentMethodModel> paymentMethods;
@override
void initState() {
super.initState();
addresses = SavedInformationData.addresses;
paymentMethods = SavedInformationData.paymentMethods;
}

// Refresh shared data
void refreshData() {
setState(() {
addresses = SavedInformationData.addresses;
paymentMethods = SavedInformationData.paymentMethods;
});
}

void showMessage(String message) {
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(content: Text(message)),
);
}

// Set default address
void setDefaultAddress(int id) {
SavedInformationData.addresses =
SavedInformationData.addresses.map((address) {
return AddressModel(
id: address.id,
fullName: address.fullName,
phone: address.phone,
city: address.city,
street: address.street,
details: address.details,
isDefault: address.id == id,
);
}).toList();

refreshData();
}

// Set default payment method
void setDefaultPayment(int id) {
SavedInformationData.paymentMethods =
SavedInformationData.paymentMethods.map((payment) {
return PaymentMethodModel(
id: payment.id,
name: payment.name,
type: payment.type,
lastFourDigits: payment.lastFourDigits,
isDefault: payment.id == id,
);
}).toList();

refreshData();
}

// Add or edit address
void showAddressDialog({AddressModel? address}) {
final isEditing = address != null;

final nameController =
TextEditingController(text: address?.fullName ?? '');

final phoneController =
TextEditingController(text: address?.phone ?? '');

final cityController =
TextEditingController(text: address?.city ?? '');

final streetController =
TextEditingController(text: address?.street ?? '');

final detailsController =
TextEditingController(text: address?.details ?? '');

showDialog(
context: context,
builder: (dialogContext) {
return AlertDialog(
title: Text(
isEditing ? 'address.edit_address'.tr() : 'address.add_address'.tr(),
),
content: SingleChildScrollView(
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
_dialogField(nameController, 'auth.full_name'.tr()),
_dialogField(phoneController, 'address.phone_number'.tr()),
_dialogField(cityController, 'address.city'.tr()),
_dialogField(streetController, 'address.street'.tr()),
_dialogField(detailsController, 'address.additional_details'.tr()),
],
),
),
actions: [
TextButton(
onPressed: () => Navigator.pop(dialogContext),
child: Text('common.cancel'.tr()),
),
ElevatedButton(
onPressed: () {
if (nameController.text.trim().isEmpty ||
phoneController.text.trim().isEmpty ||
cityController.text.trim().isEmpty) {
showMessage(
'address.required_fields'.tr(),
);
return;
}

if (isEditing) {
SavedInformationData.addresses =
 SavedInformationData.addresses.map((item) {
if (item.id == address.id) {
return AddressModel(
id: item.id,
fullName: nameController.text.trim(),
phone: phoneController.text.trim(),
city: cityController.text.trim(),
street: streetController.text.trim(),
details: detailsController.text.trim(),
isDefault: item.isDefault,
);
}

return item;
}).toList();
} else {
final newId =
SavedInformationData.addresses.isEmpty
? 1
    : SavedInformationData.addresses
    .map((item) => item.id)
    .reduce((a, b) => a > b ? a : b) +
1;

SavedInformationData.addresses.add(
AddressModel(
id: newId,
fullName: nameController.text.trim(),
phone: phoneController.text.trim(),
city: cityController.text.trim(),
street: streetController.text.trim(),
details: detailsController.text.trim(),
isDefault:
SavedInformationData.addresses.isEmpty,
),
);
}

Navigator.pop(dialogContext);
refreshData();

showMessage(
isEditing
? 'address.address_updated'.tr()
    : 'address.address_added'.tr(),
);
},
child: Text(
isEditing ? 'common.save_changes'.tr() : 'address.add_address'.tr(),
),
),
],
);
},
);
}

// Add or edit payment method
void showPaymentDialog({PaymentMethodModel? payment}) {
final isEditing = payment != null;

String selectedType = payment?.type ?? 'Cash';

final lastFourController = TextEditingController(
text: payment?.lastFourDigits ?? '',
);

showDialog(
context: context,
builder: (dialogContext) {
return StatefulBuilder(
builder: (context, setDialogState) {
return AlertDialog(
title: Text(
isEditing
? 'payment.edit_payment_method'.tr()
    : 'payment.add_payment_method'.tr(),
),
content: Column(
mainAxisSize: MainAxisSize.min,
children: [
RadioGroup<String>(
groupValue: selectedType,
onChanged: (value) {
setDialogState(() {
selectedType = value!;
});
},
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
RadioListTile<String>(
title: Text('payment.cash_on_delivery'.tr()),
value: 'Cash',
),
RadioListTile<String>(
title: Text('payment.visa_card'.tr()),
value: 'Card',
),
],
),
),

if (selectedType == 'Card')
TextField(
controller: lastFourController,
keyboardType: TextInputType.number,
maxLength: 4,
decoration: InputDecoration(
labelText: 'payment.last_four_digits'.tr(),
),
),
],
),
actions: [
TextButton(
onPressed: () => Navigator.pop(dialogContext),
child: Text('common.cancel'.tr()),
),
ElevatedButton(
onPressed: () {
if (selectedType == 'Card' &&
!RegExp(r'^\d{4}$').hasMatch(
lastFourController.text.trim(),
)) {
showMessage('payment.enter_four_digits'.tr());
return;
}

if (isEditing) {
SavedInformationData.paymentMethods =
SavedInformationData.paymentMethods
    .map((item) {
if (item.id == payment.id) {
return PaymentMethodModel(
id: item.id,
name: selectedType == 'Cash'
? 'Cash on Delivery'
    : 'Visa Card',
type: selectedType,
lastFourDigits:
selectedType == 'Card'
? lastFourController.text.trim()
    : null,
isDefault: item.isDefault,
);
}

return item;
}).toList();
} else {
final newId =
SavedInformationData.paymentMethods.isEmpty
? 1
    : SavedInformationData.paymentMethods
    .map((item) => item.id)
    .reduce((a, b) => a > b ? a : b) +
1;

SavedInformationData.paymentMethods.add(
PaymentMethodModel(
id: newId,
name: selectedType == 'Cash'
? 'Cash on Delivery'
    : 'Visa Card',
type: selectedType,
lastFourDigits:
selectedType == 'Card'
? lastFourController.text.trim()
    : null,
isDefault: SavedInformationData
    .paymentMethods.isEmpty,
),
);
}

Navigator.pop(dialogContext);
refreshData();

showMessage(
isEditing
? 'payment.payment_method_updated'.tr()
    : 'payment.payment_method_added'.tr(),
);
},
child: Text(
isEditing ? 'common.save_changes'.tr() : 'common.add'.tr(),
),
),
],
);
},
);
},
);
}

// Text field used in dialogs
Widget _dialogField(
TextEditingController controller,
String label,
) {
return Padding(
padding: const EdgeInsets.only(bottom: 12),
child: TextField(
controller: controller,
decoration: InputDecoration(
labelText: label,
border: const OutlineInputBorder(),
),
),
);
}

// Delete address
void deleteAddress(int id) {
final wasDefault = addresses.any(
(item) => item.id == id && item.isDefault,
);

SavedInformationData.addresses.removeWhere(
(item) => item.id == id,
);
 if (wasDefault &&
SavedInformationData.addresses.isNotEmpty) {
final first = SavedInformationData.addresses.first;

SavedInformationData.addresses =
SavedInformationData.addresses.map((item) {
return AddressModel(
id: item.id,
fullName: item.fullName,
phone: item.phone,
city: item.city,
street: item.street,
details: item.details,
isDefault: item.id == first.id,
);
}).toList();
}

refreshData();
showMessage('Address deleted.');
}

// Delete payment method
void deletePayment(int id) {
final wasDefault = paymentMethods.any(
(item) => item.id == id && item.isDefault,
);

SavedInformationData.paymentMethods.removeWhere(
(item) => item.id == id,
);

if (wasDefault &&
SavedInformationData.paymentMethods.isNotEmpty) {
final first = SavedInformationData.paymentMethods.first;

SavedInformationData.paymentMethods =
SavedInformationData.paymentMethods.map((item) {
return PaymentMethodModel(
id: item.id,
name: item.name,
type: item.type,
lastFourDigits: item.lastFourDigits,
isDefault: item.id == first.id,
);
}).toList();
}

refreshData();
showMessage('Payment method deleted.');
}
  @override
  Widget build(BuildContext context) {
return Scaffold(
backgroundColor: AppColors.background,
appBar: AppBar(
backgroundColor: AppColors.primary,
foregroundColor: AppColors.background,
title: Text(
'address.saved_information'.tr(),
style: TextStyle(fontWeight: FontWeight.bold),
),
),
body: SingleChildScrollView(
padding: const EdgeInsets.all(20),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
'address.manage_information'.tr(),
style: TextStyle(
fontSize: 24,
fontWeight: FontWeight.bold,
color: AppColors.primary,
),
),

const SizedBox(height: 8),

Text(
'address.manage_description'.tr(),
style: TextStyle(
color: AppColors.onSurfaceVariant,
),
),

const SizedBox(height: 28),

// Saved Addresses
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Text(
'address.saved_addresses'.tr(),
style: TextStyle(
fontSize: 19,
fontWeight: FontWeight.bold,
color: AppColors.primary,
),
),
TextButton.icon(
onPressed: () => showAddressDialog(),
icon: const Icon(Icons.add),
label: Text('common.add_new'.tr()),
),
],
),

const SizedBox(height: 12),

if (addresses.isEmpty)
Text('address.no_saved_addresses'.tr()),

...addresses.map(_buildAddressCard),

const SizedBox(height: 28),

// Payment Methods
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Text(
'payment.payment_methods'.tr(),
style: TextStyle(
fontSize: 19,
fontWeight: FontWeight.bold,
color: AppColors.primary,
),
),
TextButton.icon(
onPressed: () => showPaymentDialog(),
icon: const Icon(Icons.add),
label: Text('common.add_new'.tr()),
),
],
),

const SizedBox(height: 12),
 if (paymentMethods.isEmpty)
Text('payment.no_saved_payment_methods'.tr()),

...paymentMethods.map(_buildPaymentCard),
],
),
),
);
}

// Address card
Widget _buildAddressCard(AddressModel address) {
return Card(
color: AppColors.surfaceContainerLow,
margin: const EdgeInsets.only(bottom: 14),
child: Padding(
padding: const EdgeInsets.all(16),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
const Icon(
Icons.location_on_outlined,
color: AppColors.primary,
),
const SizedBox(width: 8),
Expanded(
child: Text(
address.fullName,
style: const TextStyle(
fontWeight: FontWeight.bold,
fontSize: 16,
),
),
),
if (address.isDefault)
_buildDefaultBadge(),
],
),

const SizedBox(height: 12),

Text('${address.street}, ${address.city}'),

if (address.details.isNotEmpty)
Text(address.details),

Text(address.phone),

const SizedBox(height: 12),

Row(
children: [
if (!address.isDefault)
TextButton(
onPressed: () =>
setDefaultAddress(address.id),
child: Text('common.set_as_default'.tr()),
),

const Spacer(),

IconButton(
onPressed: () =>
showAddressDialog(address: address),
icon: const Icon(Icons.edit_outlined),
),

IconButton(
onPressed: () => deleteAddress(address.id),
icon: const Icon(
Icons.delete_outline,
color: AppColors.error,
),
),
],
),
],
),
),
);
}

// Payment card
Widget _buildPaymentCard(PaymentMethodModel payment) {
final isCash = payment.type.toLowerCase() == 'cash';

return Card(
color: AppColors.surfaceContainerLow,
margin: const EdgeInsets.only(bottom: 14),
child: Padding(
padding: const EdgeInsets.all(16),
child: Column(
children: [
Row(
children: [
Icon(
isCash
? Icons.money
    : Icons.credit_card,
color: AppColors.primary,
),

const SizedBox(width: 10),

Expanded(
child: Text(
payment.name,
style: const TextStyle(
fontWeight: FontWeight.bold,
),
),
),

if (payment.isDefault)
_buildDefaultBadge(),
],
),

const SizedBox(height: 8),

Align(
alignment: Alignment.centerLeft,
child: Text(
isCash
? 'payment.pay_on_arrival'.tr()
    : '${'payment.card_ending'.tr()} ${payment.lastFourDigits}',
),
),

const SizedBox(height: 12),

Row(
children: [
if (!payment.isDefault)
TextButton(
onPressed: () =>
setDefaultPayment(payment.id),
child: Text('common.set_as_default'.tr()),
),

const Spacer(),
 IconButton(
onPressed: () =>
showPaymentDialog(payment: payment),
icon: const Icon(Icons.edit_outlined),
),

IconButton(
onPressed: () => deletePayment(payment.id),
icon: const Icon(
Icons.delete_outline,
color: AppColors.error,
),
),
],
),
],
),
),
);
}

// Default badge
Widget _buildDefaultBadge() {
return Container(
padding: const EdgeInsets.symmetric(
horizontal: 10,
vertical: 5,
),
decoration: BoxDecoration(
color: AppColors.primary,
borderRadius: BorderRadius.circular(20),
),
child: Text(
'common.default'.tr(),
style: TextStyle(
color: AppColors.background,
fontSize: 11,
fontWeight: FontWeight.bold,
),
),
);
  }
}