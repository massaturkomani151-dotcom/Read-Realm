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
    return books.fold(0, (sum, book) => sum + book.price);
  }

  // Remove a book from the borrowing request.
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

  // Open the calendar to select a return date.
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

  // Format the selected date.
  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // Continue to the confirmation screen.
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
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.primary,
        foregroundColor: AppColors.background,
        title: Text(
          LocalsKeys.borrowRequest.tr(),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.background,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.size20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LocalsKeys.bookSelectedBooks.tr(),
              style: TextStyle(
                fontSize: AppSizes.size20,
                fontWeight: FontWeight.bold,
                color: colors.onSurface,
              ),
            ),

            const SizedBox(height: AppSizes.size16),
            // Show selected books.
            if (books.isEmpty)
              Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.size25),
                  child: Column(
                    children: [
                      Icon(
                        Icons.menu_book,
                        size: AppSizes.size45,
                        color: colors.primary,
                      ),
                      SizedBox(height: AppSizes.size12),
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
              )
            else
              ...books.map((book) => buildBookCard(book)),

            const SizedBox(height: AppSizes.size24),

            OrderPriceSummary(
              bookCountLabel: LocalsKeys.borrowNumberOfBooks.tr(),
              bookCount: '${books.length}',
              totalPriceLabel: LocalsKeys.borrowTotalPrice.tr(),
              totalPrice: '$totalPrice ${LocalsKeys.orderCurrency.tr()}',
            ),

            const SizedBox(height: AppSizes.size24),

            SizedBox(
              width: double.infinity,
              height: AppSizes.size52,

              child: ElevatedButton(
                onPressed: continueToNextScreen,

                child: Text(
                  LocalsKeys.commonContinue.tr(),
                  style: TextStyle(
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

  // Build a card for each selected book.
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
                // Book image.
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

                        style: TextStyle(color: colors.onSurface),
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

// class OrderPriceSummary extends StatelessWidget {
//   final String bookCountLabel;
//   final String bookCount;
//   final String totalPriceLabel;
//   final String totalPrice;
//   final bool showDivider;

//   const OrderPriceSummary({
//     super.key,
//     required this.bookCountLabel,
//     required this.bookCount,
//     required this.totalPriceLabel,
//     required this.totalPrice,
//     this.showDivider = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(AppSizes.size18),
//       decoration: BoxDecoration(
//         color: AppColors.surfaceContainerLow,
//         borderRadius: BorderRadius.circular(AppSizes.size14),
//         border: Border.all(color: AppColors.outline),
//       ),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 bookCountLabel,
//                 style: const TextStyle(color: AppColors.onSurfaceVariant),
//               ),
//               Text(
//                 bookCount,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.primary,
//                 ),
//               ),
//             ],
//           ),
//           if (showDivider)
//             const Divider(height: AppSizes.size25)
//           else
//             const SizedBox(height: AppSizes.size14),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 totalPriceLabel,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: AppSizes.size17,
//                   color: AppColors.primary,
//                 ),
//               ),
//               Text(
//                 totalPrice,
//                 style: const TextStyle(
//                   fontSize: AppSizes.size18,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.secondary,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
