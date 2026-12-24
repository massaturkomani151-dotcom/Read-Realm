import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/pages/confirm_order_payment_page.dart';
import '../models/book_item_model.dart';

class BorrowRequestPage extends StatefulWidget {
final List<BookItem>? books;

const BorrowRequestPage({
super.key,
this.books,
});

@override
State<BorrowRequestPage> createState() =>
_BorrowRequestPageState();
}

class _BorrowRequestPageState
extends State<BorrowRequestPage> {

late List<BookItem> books;

// Each book has its own return date.
final Map<int, DateTime?> returnDates = {};

@override
void initState() {
super.initState();

// Create a separate list to avoid modifying the original list.
books = List<BookItem>.from(widget.books ?? sampleBooks);

for (var book in books) {
returnDates[book.id] = null;
}
}

// Calculate the total price automatically.
int get totalPrice {
return books.fold(
0,
(sum, book) => sum + book.price,
);
}

// Remove a book from the borrowing request.
void removeBook(BookItem book) {
setState(() {
books.removeWhere(
(item) => item.id == book.id,
);

returnDates.remove(book.id);
});

ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text(
'${book.title} removed from your request.',
),
duration: const Duration(seconds: 2),
),
);
}

// Open the calendar to select a return date.
Future<void> selectReturnDate(BookItem book) async {
final today = DateUtils.dateOnly(DateTime.now());

final selectedDate = await showDatePicker(
context: context,
initialDate: returnDates[book.id] ?? today,
firstDate: today,
lastDate: today.add(
const Duration(days: 90),
),
);

if (selectedDate != null) {
setState(() {
returnDates[book.id] = selectedDate;
});
}
}

// Format the selected date.
String formatDate(DateTime date) {
return '${date.day}/${date.month}/${date.year}';
}

// Continue to the confirmation screen.
void continueToNextScreen() {

if (books.isEmpty) {
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text(
'validation.select_at_least_one_book'.tr(),
),
),
);

return;
}

final hasMissingDate = books.any(
(book) => returnDates[book.id] == null,
);

if (hasMissingDate) {
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text(
'validation.select_return_date_every_book'.tr(),
),
),
);

return;
}

Navigator.push(
context,
MaterialPageRoute(
builder: (context) => ConfirmOrderPaymentPage(
books: books,
returnDates: returnDates,
),
),
);
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: AppColors.background,

appBar: AppBar(
backgroundColor: AppColors.primary,
foregroundColor: AppColors.background,
title: Text(
  'borrow.borrow_request'.tr(),
style: TextStyle(
fontWeight: FontWeight.bold,
color: AppColors.background,
),
),
),

body: SingleChildScrollView(
padding: const EdgeInsets.all(20),

child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [

Text(
'book.selected_books'.tr(),
style: TextStyle(
fontSize: 20,
fontWeight: FontWeight.bold,
color: AppColors.primary,
),
),

const SizedBox(height: 16),
 // Show selected books.
if (books.isEmpty)
Container(
width: double.infinity,
padding: const EdgeInsets.all(25),
decoration: BoxDecoration(
color: AppColors.surfaceContainerLow,
borderRadius: BorderRadius.circular(14),
),
child: Column(
children: [
Icon(
Icons.menu_book,
size: 45,
color: AppColors.primary,
),
SizedBox(height: 12),
Text(
'book.no_books_selected'.tr(),
style: TextStyle(
fontSize: 16,
fontWeight: FontWeight.bold,
color: AppColors.primary,
),
),
],
),
)
else
...books.map(
(book) => buildBookCard(book),
),

const SizedBox(height: 24),

buildPriceSummary(),

const SizedBox(height: 24),

SizedBox(
width: double.infinity,
height: 52,

child: ElevatedButton(
onPressed: continueToNextScreen,

child: Text(
'common.continue'.tr(),
style: TextStyle(
fontSize: 16,
fontWeight: FontWeight.bold,
),
),
),
),
],
),
),
);
}

// Build a card for each selected book.
Widget buildBookCard(BookItem book) {
return Card(
margin: const EdgeInsets.only(bottom: 16),

color: AppColors.background,

child: Padding(
padding: const EdgeInsets.all(14),

child: Column(
crossAxisAlignment: CrossAxisAlignment.start,

children: [

Row(
crossAxisAlignment: CrossAxisAlignment.start,
children: [

// Book image.
ClipRRect(
borderRadius: BorderRadius.circular(10),

child: Image.asset(
book.imageUrl,
width: 85,
height: 115,
fit: BoxFit.cover,

errorBuilder: (
context,
error,
stackTrace,
) {
return Container(
width: 85,
height: 115,
color: AppColors.surfaceContainer,

child: const Icon(
Icons.menu_book,
size: 35,
color: AppColors.primary,
),
);
},
),
),

const SizedBox(width: 14),

// Book information.
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,

children: [

// Book title and delete button.
Row(
children: [

Expanded(
child: Text(
book.title,
style: const TextStyle(
fontSize: 16,
fontWeight: FontWeight.bold,
color: AppColors.primary,
),
),
),

IconButton(
onPressed: () {
removeBook(book);
},
 icon: const Icon(
Icons.delete_outline,
color: AppColors.secondary,
size: 24,
),

tooltip: 'book.remove_book'.tr(),
),
],
),

const SizedBox(height: 6),

Text(
book.author,
style: const TextStyle(
fontSize: 13,
color: AppColors.onSurfaceVariant,
),
),

const SizedBox(height: 12),

Text(
'${book.price} SYP',
style: const TextStyle(
fontSize: 15,
fontWeight: FontWeight.bold,
color: AppColors.secondary,
),
),
],
),
),
],
),

const Divider(height: 28),

Text(
'borrow.return_date'.tr(),
style: TextStyle(
fontWeight: FontWeight.bold,
color: AppColors.onSurface,
),
),

const SizedBox(height: 10),

InkWell(
onTap: () => selectReturnDate(book),

child: Container(
padding: const EdgeInsets.all(12),

decoration: BoxDecoration(
color: AppColors.background,
borderRadius: BorderRadius.circular(10),

border: Border.all(
color: AppColors.outline,
),
),

child: Row(
children: [

const Icon(
Icons.calendar_month,
color: AppColors.primary,
),

const SizedBox(width: 10),

Expanded(
child: Text(
returnDates[book.id] == null
? 'borrow.select_return_date'.tr()
    : formatDate(
returnDates[book.id]!,
),

style: TextStyle(
color: returnDates[book.id] == null
? AppColors.onSurfaceVariant
    : AppColors.onSurface,
),
),
),

const Icon(
Icons.edit_calendar,
color: AppColors.secondary,
),
],
),
),
),
],
),
),
);
}

// Display the price summary.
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
Text(
'borrow.number_of_books'.tr(),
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

const SizedBox(height: 14),

Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
 children: [
Text(
'borrow.total_price'.tr(),
style: TextStyle(
fontWeight: FontWeight.bold,
fontSize: 17,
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
}