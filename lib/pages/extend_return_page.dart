import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import '../models/book_item_model.dart';

class ExtendReturnPage extends StatefulWidget {
  final BookItem book;
  final DateTime currentReturnDate;

  const ExtendReturnPage({
    super.key,
    required this.book,
    required this.currentReturnDate,
  });

  @override
  State<ExtendReturnPage> createState() => _ExtendReturnPageState();
}

class _ExtendReturnPageState extends State<ExtendReturnPage> {
  DateTime? newReturnDate;
  bool extensionRequested = false;
  bool returnRequested = false;

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> selectNewReturnDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: widget.currentReturnDate.add(const Duration(days: 1)),
      firstDate: widget.currentReturnDate.add(const Duration(days: 1)),
      lastDate: widget.currentReturnDate.add(const Duration(days: 90)),
    );

    if (selectedDate != null) {
      setState(() {
        newReturnDate = selectedDate;
      });
    }
  }

  void submitExtensionRequest() {
    if (newReturnDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LocalsKeys.validationSelectNewReturnDate.tr())),
      );
      return;
    }

    setState(() {
      extensionRequested = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(LocalsKeys.orderExtensionSubmitted.tr())),
    );
  }

  void submitReturnRequest() {
    setState(() {
      returnRequested = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(LocalsKeys.orderReturnSubmitted.tr())),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.primary,
        foregroundColor: AppColors.background,
        title: Text(
          LocalsKeys.orderBorrowingManagement.tr(),
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.size20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Book Information
            Card(
              margin: EdgeInsets.zero,

              child: Padding(
                padding: const EdgeInsets.all(AppSizes.size16),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppSizes.size10),
                      child: Image.asset(
                        widget.book.imageUrl,
                        width: AppSizes.size75,
                        height: AppSizes.size100,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: AppSizes.size75,
                            height: AppSizes.size100,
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
                          Text(
                            widget.book.title,
                            style: TextStyle(
                              fontSize: AppSizes.size17,
                              fontWeight: FontWeight.bold,
                              color: colors.onSurface,
                            ),
                          ),

                          const SizedBox(height: AppSizes.size7),

                          Text(
                            widget.book.author,
                            style: TextStyle(
                              color: isDark
                                  ? AppColors.background
                                  : AppColors.grey2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSizes.size28),
            // Extend Borrowing Section
            Text(
              LocalsKeys.orderExtendBorrowing.tr(),
              style: TextStyle(
                fontSize: AppSizes.size20,
                fontWeight: FontWeight.bold,
                color: colors.onSurface,
              ),
            ),

            const SizedBox(height: AppSizes.size12),

            Card(
              margin: EdgeInsets.zero,

              child: Padding(
                padding: const EdgeInsets.all(AppSizes.size18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      LocalsKeys.orderCurrentReturnDate.tr(),
                      style: TextStyle(
                        color: isDark ? AppColors.background : AppColors.grey2,
                      ),
                    ),

                    const SizedBox(height: AppSizes.size6),

                    Text(
                      formatDate(widget.currentReturnDate),
                      style: TextStyle(
                        fontSize: AppSizes.size17,
                        fontWeight: FontWeight.bold,
                        color: colors.onSurface,
                      ),
                    ),

                    const SizedBox(height: AppSizes.size20),

                    Text(
                      LocalsKeys.orderNewReturnDate.tr(),
                      style: TextStyle(
                        color: isDark ? AppColors.background : AppColors.grey2,
                      ),
                    ),

                    const SizedBox(height: AppSizes.size10),

                    InkWell(
                      onTap: selectNewReturnDate,
                      borderRadius: BorderRadius.circular(AppSizes.size12),

                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppSizes.size15),
                        decoration: BoxDecoration(
                          color: colors.surface,
                          borderRadius: BorderRadius.circular(AppSizes.size12),
                          border: Border.all(color: colors.outline),
                        ),

                        child: Row(
                          children: [
                            Icon(
                              Icons.calendar_month_outlined,
                              color: colors.primary,
                            ),

                            const SizedBox(width: AppSizes.size10),

                            Expanded(
                              child: Text(
                                newReturnDate == null
                                    ? LocalsKeys.orderSelectNewReturnDateHint
                                          .tr()
                                    : formatDate(newReturnDate!),
                                style: TextStyle(color: colors.onSurface),
                              ),
                            ),

                            Icon(
                              Icons.keyboard_arrow_down,
                              color: colors.primary,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSizes.size20),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: extensionRequested
                            ? null
                            : submitExtensionRequest,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSizes.size15,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppSizes.size12,
                            ),
                          ),
                        ),
                        child: Text(
                          extensionRequested
                              ? LocalsKeys.orderRequestSubmitted.tr()
                              : LocalsKeys.orderSubmitExtensionRequest.tr(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSizes.size30),
            // Return Request Section
            Text(
              LocalsKeys.orderReturnRequest.tr(),
              style: TextStyle(
                fontSize: AppSizes.size20,
                fontWeight: FontWeight.bold,
                color: colors.onSurface,
              ),
            ),

            const SizedBox(height: AppSizes.size12),

            Card(
              margin: EdgeInsets.zero,

              child: Padding(
                padding: const EdgeInsets.all(AppSizes.size18),
                child: Column(
                  children: [
                    Icon(
                      Icons.assignment_return_outlined,
                      size: AppSizes.size42,
                      color: isDark ? AppColors.gold : AppColors.secondary,
                    ),

                    const SizedBox(height: AppSizes.size12),

                    Text(
                      LocalsKeys.orderReadyToReturn.tr(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: AppSizes.size17,
                        fontWeight: FontWeight.bold,
                        color: colors.onSurface,
                      ),
                    ),

                    const SizedBox(height: AppSizes.size8),

                    Text(
                      LocalsKeys.orderSubmitReturnDescription.tr(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isDark ? AppColors.background : AppColors.grey2,
                      ),
                    ),

                    const SizedBox(height: AppSizes.size18),

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: returnRequested ? null : submitReturnRequest,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: isDark
                              ? AppColors.gold
                              : AppColors.secondary,
                          side: BorderSide(
                            color: isDark
                                ? AppColors.gold
                                : AppColors.secondary,
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSizes.size14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppSizes.size12,
                            ),
                          ),
                        ),
                        child: Text(
                          returnRequested
                              ? LocalsKeys.orderReturnRequestSubmitted.tr()
                              : LocalsKeys.orderSubmitReturnRequest.tr(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSizes.size25),
          ],
        ),
      ),
    );
  }
}
