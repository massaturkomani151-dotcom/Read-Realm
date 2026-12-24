import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/models/saved_information_model.dart';
import 'package:library_system/pages/my_orders_archive_page.dart';

import '../models/book_item_model.dart';
import '../models/address_model.dart';
import '../models/payment_method_model.dart';
import '../models/borrow_order_model.dart';

class ConfirmOrderPaymentPage extends StatefulWidget {
final List<BookItem> books;
final Map<int, DateTime?> returnDates;

const ConfirmOrderPaymentPage({
super.key,
this.books = const [],
this.returnDates = const {},
});

@override
State<ConfirmOrderPaymentPage> createState() =>
_ConfirmOrderPaymentPageState();
}

class _ConfirmOrderPaymentPageState
extends State<ConfirmOrderPaymentPage> {

late List<BookItem> books;
late List<PaymentMethodModel> paymentMethods;

int? selectedPaymentId;

// Address Controllers
final fullNameController = TextEditingController();
final phoneController = TextEditingController();
final cityController = TextEditingController();
final streetController = TextEditingController();
final detailsController = TextEditingController();

// Card Controller
final cardNumberController = TextEditingController();

final addressFormKey = GlobalKey<FormState>();
final cardFormKey = GlobalKey<FormState>();

@override
void initState() {
super.initState();

books = widget.books.isEmpty ? sampleBooks : widget.books;

paymentMethods = SavedInformationData.paymentMethods;

if (paymentMethods.isNotEmpty) {
final defaultPayment = paymentMethods.firstWhere(
(payment) => payment.isDefault,
orElse: () => paymentMethods.first,
);

selectedPaymentId = defaultPayment.id;
}
}

@override
void dispose() {
fullNameController.dispose();
phoneController.dispose();
cityController.dispose();
streetController.dispose();
detailsController.dispose();
cardNumberController.dispose();

super.dispose();
}

int get totalPrice {
return books.fold(
0,
(sum, book) => sum + book.price,
);
}

String formatDate(DateTime date) {
return '${date.day}/${date.month}/${date.year}';
}

PaymentMethodModel? get selectedPayment {
for (final method in paymentMethods) {
if (method.id == selectedPaymentId) {
return method;
}
}

return null;
}

bool get isCardSelected {
return selectedPayment?.type == 'Card';
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: AppColors.background,

appBar: AppBar(
backgroundColor: AppColors.primary,
foregroundColor: AppColors.surfaceContainer,
title: const Text(
'Confirm Order',
style: TextStyle(
fontWeight: FontWeight.bold,
color: AppColors.surfaceContainer,
),
),
),

body: SingleChildScrollView(
padding: const EdgeInsets.all(20),

child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [

sectionTitle('Order Summary'),
const SizedBox(height: 14),

...books.map((book) => buildBookItem(book)),

const SizedBox(height: 24),

sectionTitle('Delivery Address'),
const SizedBox(height: 14),

buildAddressForm(),

const SizedBox(height: 24),

sectionTitle('Payment Method'),
const SizedBox(height: 14),

if (paymentMethods.isEmpty)
Text('payment.no_payment_methods_available'.tr())
else
RadioGroup<int>(
groupValue: selectedPaymentId,
onChanged: (value) {
 setState(() {
selectedPaymentId = value;
});
},
child: Column(
children: paymentMethods.map((method) {
return buildPaymentCard(method);
}).toList(),
),
),

if (isCardSelected) ...[
const SizedBox(height: 18),
sectionTitle('Card Information'),
const SizedBox(height: 12),
buildCardForm(),
],

const SizedBox(height: 24),

buildPriceSummary(),

const SizedBox(height: 25),

SizedBox(
width: double.infinity,
height: 54,

child: ElevatedButton(
onPressed: confirmOrder,

style: ElevatedButton.styleFrom(
backgroundColor: AppColors.primary,
foregroundColor: AppColors.surfaceContainer,
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
),
),

child: const Text(
'Confirm Order',
style: TextStyle(
fontSize: 16,
fontWeight: FontWeight.bold,
),
),
),
),

const SizedBox(height: 20),
],
),
),
);
}

// Section Title
Widget sectionTitle(String title) {
return Text(
title,
style: const TextStyle(
fontSize: 19,
fontWeight: FontWeight.bold,
color: AppColors.primary,
),
);
}

// Book Item
Widget buildBookItem(BookItem book) {
final returnDate = widget.returnDates[book.id];

return Card(
margin: const EdgeInsets.only(bottom: 12),
color: AppColors.background,

child: Padding(
padding: const EdgeInsets.all(12),

child: Row(
children: [
ClipRRect(
borderRadius: BorderRadius.circular(8),

child: Image.asset(
book.imageUrl,
width: 65,
height: 85,
fit: BoxFit.cover,

errorBuilder: (context, error, stackTrace) {
return Container(
width: 65,
height: 85,
color: AppColors.surfaceContainer,
child: const Icon(
Icons.menu_book,
color: AppColors.primary,
),
);
},
),
),

const SizedBox(width: 12),

Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
book.title,
style: const TextStyle(
fontWeight: FontWeight.bold,
color: AppColors.primary,
),
),

const SizedBox(height: 5),

Text(
book.author,
style: const TextStyle(
fontSize: 13,
color: AppColors.onSurfaceVariant,
),
),

const SizedBox(height: 8),

Text(
returnDate == null
? 'Return date not selected'
    : 'Return: ${formatDate(returnDate)}',
style: const TextStyle(
fontSize: 12,
color: AppColors.secondary,
),
),

const SizedBox(height: 5),
 Text(
'${book.price} SYP',
style: const TextStyle(
fontWeight: FontWeight.bold,
color: AppColors.secondary,
),
),
],
),
),
],
),
),
);
}

// Address Form
Widget buildAddressForm() {
return Form(
key: addressFormKey,

child: Column(
children: [
buildTextField(
controller: fullNameController,
label: 'auth.full_name'.tr(),
icon: Icons.person_outline,
required: true,
),

buildTextField(
controller: phoneController,
label: 'address.phone_number'.tr(),
icon: Icons.phone_outlined,
keyboardType: TextInputType.phone,
required: true,
),

buildTextField(
controller: cityController,
label: 'address.city'.tr(),
icon: Icons.location_city_outlined,
required: true,
),

buildTextField(
controller: streetController,
label: 'address.street'.tr(),
icon: Icons.signpost_outlined,
),

buildTextField(
controller: detailsController,
label: 'address.additional_details'.tr(),
icon: Icons.home_outlined,
),
],
),
);
}

// Reusable Text Field
Widget buildTextField({
required TextEditingController controller,
required String label,
required IconData icon,
TextInputType keyboardType = TextInputType.text,
bool required = false,
}) {
return Padding(
padding: const EdgeInsets.only(bottom: 14),

child: TextFormField(
controller: controller,
keyboardType: keyboardType,
 inputFormatters:
 (label == 'Full Name' || label == 'City')
     ? [
  FilteringTextInputFormatter.allow(
   RegExp(r'[a-zA-Z\u0600-\u06FF\s]'),
  ),
 ]
     : null,

decoration: InputDecoration(
labelText: label,
prefixIcon: Icon(icon),
filled: true,
fillColor: AppColors.background,

border: OutlineInputBorder(
borderRadius: BorderRadius.circular(12),
),

focusedBorder: OutlineInputBorder(
borderRadius: BorderRadius.circular(12),
borderSide: const BorderSide(
color: AppColors.primary,
width: 1.5,
),
),
),

validator: required
? (value) {
if (value == null || value.trim().isEmpty) {
return 'Please enter $label';
}

return null;
}
    : null,
),
);
}

// Payment Card
Widget buildPaymentCard(PaymentMethodModel method) {
return Card(
margin: const EdgeInsets.only(bottom: 12),
color: AppColors.background,

child: InkWell(
borderRadius: BorderRadius.circular(12),

onTap: () {
setState(() {
selectedPaymentId = method.id;
});
},

child: Padding(
padding: const EdgeInsets.all(14),

child: Row(
children: [
Radio<int>(
value: method.id,
activeColor: AppColors.secondary,
),

Icon(
method.type == 'Cash'
? Icons.payments_outlined
    : Icons.credit_card,
color: AppColors.primary,
size: 28,
),

const SizedBox(width: 12),

Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
method.name,
style: const TextStyle(
fontWeight: FontWeight.bold,
color: AppColors.primary,
),
),

if (method.lastFourDigits != null)
Text(
'Ending in ${method.lastFourDigits}',
style: const TextStyle(
fontSize: 12,
color: AppColors.onSurfaceVariant,
),
),
],
),
),
],
),
),
),
);
}

// Card Form
Widget buildCardForm() {
return Form(
key: cardFormKey,

child: Column(
children: [
const Text(
'Demo only: use fictional information.',
style: TextStyle(
color: AppColors.onSurfaceVariant,
fontSize: 12,
),
),

const SizedBox(height: 12),

TextFormField(
controller: cardNumberController,
keyboardType: TextInputType.number,

inputFormatters: [
FilteringTextInputFormatter.digitsOnly,
],

decoration: InputDecoration(
labelText: 'payment.card_number'.tr(),
prefixIcon: const Icon(Icons.credit_card),
filled: true,
fillColor: AppColors.background,

border: OutlineInputBorder(
borderRadius: BorderRadius.circular(12),
),

focusedBorder: OutlineInputBorder(
borderRadius: BorderRadius.circular(12),
borderSide: const BorderSide(
color: AppColors.primary,
width: 1.5,
),
),
),

validator: (value) {
if (value == null || value.trim().isEmpty) {
return 'Please enter Card Number';
}

return null;
},
),
],
),
);
}

// Price Summary
Widget buildPriceSummary() {
return Container(
padding: const EdgeInsets.all(18),

decoration: BoxDecoration(
color: AppColors.surfaceContainerLow,
borderRadius: BorderRadius.circular(14),

border: Border.all(
color: AppColors.outline,
),
),

child: Column(
children: [
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,

children: [
const Text(
'Number of Books',
style: TextStyle(
color: AppColors.onSurfaceVariant,
),
),

Text(
'${books.length}',
style: const TextStyle(
fontWeight: FontWeight.bold,
color: AppColors.primary,
),
),
],
),

const Divider(height: 25),

Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,

children: [
const Text(
'Total Price',
style: TextStyle(
fontSize: 17,
fontWeight: FontWeight.bold,
color: AppColors.primary,
),
),

Text(
'$totalPrice SYP',
style: const TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
color: AppColors.secondary,
),
),
],
),
],
),
);
}

// Confirm Order
void confirmOrder() {
if (books.isEmpty) {
showMessage('There are no books in your order.');
return;
}

if (!addressFormKey.currentState!.validate()) {
return;
}
if (selectedPaymentId == null) {
showMessage('Please select a payment method.');
return;
}

final hasMissingDate = books.any(
(book) => widget.returnDates[book.id] == null,
);

if (hasMissingDate) {
showMessage('Please select a return date for every book.');
return;
}

if (isCardSelected &&
!cardFormKey.currentState!.validate()) {
return;
}

final newAddress = AddressModel(
id: DateTime.now().millisecondsSinceEpoch,
fullName: fullNameController.text.trim(),
phone: phoneController.text.trim(),
city: cityController.text.trim(),
street: streetController.text.trim(),
details: detailsController.text.trim(),
isDefault: false,
);

SavedInformationData.addresses.add(newAddress);

final selectedPayment = paymentMethods.firstWhere(
(method) => method.id == selectedPaymentId,
);

final newOrder = BorrowOrder(
id: DateTime.now().millisecondsSinceEpoch,
books: List<BookItem>.from(books),
orderDate: DateTime.now(),

returnDates: {
for (final book in books)
book.id: widget.returnDates[book.id]!,
},

deliveryAddress:
'${newAddress.fullName}, '
'${newAddress.street.isEmpty ? '' : '${newAddress.street}, '}'
'${newAddress.city}, '
'${newAddress.details}',

paymentMethod: selectedPayment.name,
totalPrice: totalPrice.toDouble(),
status: 'Pending',
);

Navigator.pushReplacement(
context,

MaterialPageRoute(
builder: (context) => MyOrdersArchivePage(
orders: [newOrder, ...sampleOrders],
),
),
);
}

void showMessage(String message) {
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text(message),
),
);
}
}