import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/pages/confirm_order_payment_page.dart';
import 'package:library_system/widgets/order_price_summary.dart';
import '../models/book_item_model.dart';

class BorrowRequestPage extends StatefulWidget {
  final List<BookItem>? books;

  const BorrowRequestPage({super.key, this.books});

  @override
  State<BorrowRequestPage> createState() => _BorrowRequestPageState();
}

class _BorrowRequestPageState extends State<BorrowRequestPage> {
  late List<BookItem> books;
  final Map<int, DateTime?> returnDates = {};

  @override
  void initState() {
    super.initState();
    books = List<BookItem>.from(widget.books ?? sampleBooks);
    for (var book in books) {
      returnDates[book.id] = null;
    }
  }

  int get totalPrice {
    return books.fold(0, (sum, book) => sum + book.price);
  }

  void removeBook(BookItem book) {
    setState(() {
      books.removeWhere((item) => item.id == book.id);
      returnDates.remove(book.id);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${book.title} - ${LocalsKeys.bookRemoveBook.tr()}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> selectReturnDate(BookItem book) async {
    final today = DateUtils.dateOnly(DateTime.now());

    final selectedDate = await showDatePicker(
      context: context,
      initialDate: returnDates[book.id] ?? today,
      firstDate: today,
      lastDate: today.add(const Duration(days: 90)),
    );

    if (selectedDate != null) {
      setState(() {
        returnDates[book.id] = selectedDate;
      });
    }
  }

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void continueToNextScreen() {
    if (books.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LocalsKeys.validationSelectAtLeastOneBook.tr())),
      );
      return;
    }

    final hasMissingDate = books.any((book) => returnDates[book.id] == null);

    if (hasMissingDate) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(LocalsKeys.validationSelectReturnDateEveryBook.tr()),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ConfirmOrderPaymentPage(books: books, returnDates: returnDates),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        title: Text(
          LocalsKeys.borrowRequest.tr(),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: colors.onSurface,
            fontSize: AppSizes.size20,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: AppSizes.size20,
          right: AppSizes.size20,
          top: AppSizes.size12,
          bottom: 105,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  LocalsKeys.bookSelectedBooks.tr(),
                  style: TextStyle(
                    fontSize: AppSizes.size18,
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(width: AppSizes.size8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.size10,
                    vertical: AppSizes.size2,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.gold : AppColors.primary,
                    borderRadius: BorderRadius.circular(AppSizes.size12),
                  ),
                  child: Text(
                    '${books.length}',
                    style: TextStyle(
                      color: isDark ? AppColors.primary : AppColors.onPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: AppSizes.size13,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSizes.size16),

            if (books.isEmpty)
              SizedBox(
                width: double.infinity,
                child: Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.size25),
                    child: Column(
                      children: [
                        Icon(
                          Icons.menu_book_rounded,
                          size: AppSizes.size45,
                          color: colors.primary,
                        ),
                        const SizedBox(height: AppSizes.size12),
                        Text(
                          LocalsKeys.bookNoBooksSelected.tr(),
                          style: TextStyle(
                            fontSize: AppSizes.size16,
                            fontWeight: FontWeight.bold,
                            color: colors.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              Column(
                children: books.map((book) => buildBookCard(book)).toList(),
              ),

            const SizedBox(height: AppSizes.size20),

            OrderPriceSummary(
              bookCountLabel: LocalsKeys.borrowNumberOfBooks.tr(),
              bookCount: '${books.length}',
              totalPriceLabel: LocalsKeys.borrowTotalPrice.tr(),
              totalPrice: '$totalPrice ${LocalsKeys.orderCurrency.tr()}',
            ),

            const SizedBox(height: AppSizes.size20),

            SizedBox(
              width: double.infinity,
              height: AppSizes.size52,
              child: ElevatedButton(
                onPressed: continueToNextScreen,
                child: Text(
                  LocalsKeys.commonContinue.tr(),
                  style: const TextStyle(
                    fontSize: AppSizes.size16,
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

  Widget buildBookCard(BookItem book) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.size16),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.size14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.size10),
                  child: Image.network(
                    book.imageUrl,
                    width: AppSizes.size85,
                    height: AppSizes.size115,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: AppSizes.size85,
                        height: AppSizes.size115,
                        color: colors.surface,
                        child: Icon(
                          Icons.menu_book,
                          size: AppSizes.size35,
                          color: colors.primary,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: AppSizes.size14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              book.title,
                              style: TextStyle(
                                fontSize: AppSizes.size16,
                                fontWeight: FontWeight.bold,
                                color: colors.onSurface,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              removeBook(book);
                            },
                            icon: const Icon(
                              Icons.delete_outline,
                              color: AppColors.error,
                              size: AppSizes.size24,
                            ),
                            tooltip: LocalsKeys.bookRemoveBook.tr(),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSizes.size6),
                      Text(
                        book.author,
                        style: TextStyle(
                          fontSize: AppSizes.size13,
                          color: isDark
                              ? AppColors.background
                              : AppColors.grey2,
),
),
const SizedBox(height: AppSizes.size12),
Text(
'${book.price} ${LocalsKeys.orderCurrency.tr()}',
style: TextStyle(
fontSize: AppSizes.size15,
fontWeight: FontWeight.bold,
color: colors.primary,
),
),
],
),
),
],
),
const Divider(height: AppSizes.size28),
Text(
LocalsKeys.borrowReturnDate.tr(),
style: TextStyle(
fontWeight: FontWeight.bold,
color: colors.onSurface,
),
),
const SizedBox(height: AppSizes.size10),
InkWell(
borderRadius: BorderRadius.circular(AppSizes.size10),
onTap: () => selectReturnDate(book),
child: Container(
padding: const EdgeInsets.all(AppSizes.size12),
decoration: BoxDecoration(
color: colors.surface,
borderRadius: BorderRadius.circular(AppSizes.size10),
border: Border.all(color: colors.outline),
),
child: Row(
children: [
Icon(Icons.calendar_month, color: colors.primary),
const SizedBox(width: AppSizes.size10),
Expanded(
child: Text(
returnDates[book.id] == null
? LocalsKeys.borrowSelectReturnDate.tr()
: formatDate(returnDates[book.id]!),
style: TextStyle(
color: returnDates[book.id] == null
? colors.onSurface.withOpacity(0.6)
: colors.onSurface,
fontWeight: returnDates[book.id] == null
? FontWeight.normal
: FontWeight.bold,
),
),
),
Icon(
Icons.edit_calendar,
color: isDark ? AppColors.gold : AppColors.secondary,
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
}