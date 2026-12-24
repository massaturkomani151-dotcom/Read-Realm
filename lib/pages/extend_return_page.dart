import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/theme/app_colors.dart';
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
        SnackBar(content: Text('validation.select_new_return_date'.tr())),
      );
      return;
    }

    setState(() {
      extensionRequested = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('order.extension_submitted'.tr()),
      ),
    );
  }

  void submitReturnRequest() {
    setState(() {
      returnRequested = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('order.return_submitted'.tr())),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.background,
        title: const Text(
          'Borrowing Management',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Book Information
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(16),
              ),

              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      widget.book.imageUrl,
                      width: 75,
                      height: 100,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 75,
                          height: 100,
                          color: AppColors.surfaceContainer,
                          child: const Icon(Icons.menu_book, size: 35),
                        );
                      },
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.book.title,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppColors.onSurface,
                          ),
                        ),

                        const SizedBox(height: 7),

                        Text(
                          widget.book.author,
                          style: const TextStyle(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),
            // Extend Borrowing Section
            const Text(
              'Extend Borrowing',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.outline),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Current Return Date',
                    style: TextStyle(color: AppColors.onSurfaceVariant),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    formatDate(widget.currentReturnDate),
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.onSurface,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'New Return Date',
                    style: TextStyle(color: AppColors.onSurfaceVariant),
                  ),

                  const SizedBox(height: 10),

                  InkWell(
                    onTap: selectNewReturnDate,
                    borderRadius: BorderRadius.circular(12),

                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.outline),
                      ),

                      child: Row(
                        children: [
                          const Icon(
                            Icons.calendar_month_outlined,
                            color: AppColors.secondary,
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              newReturnDate == null
                                  ? 'Select new return date'
                                  : formatDate(newReturnDate!),
                              style: const TextStyle(
                                color: AppColors.onSurface,
                              ),
                            ),
                          ),

                          const Icon(
                            Icons.keyboard_arrow_down,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: extensionRequested
                          ? null
                          : submitExtensionRequest,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.background,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        extensionRequested
                            ? 'Request Submitted'
                            : 'Submit Extension Request',
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
            // Return Request Section
            const Text(
              'Return Request',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.outline),
              ),

              child: Column(
                children: [
                  const Icon(
                    Icons.assignment_return_outlined,
                    size: 42,
                    color: AppColors.secondary,
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Ready to return your book?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.onSurface,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Submit a return request to start the return process.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.onSurfaceVariant),
                  ),

                  const SizedBox(height: 18),

                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: returnRequested ? null : submitReturnRequest,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.secondary,
                        side: const BorderSide(color: AppColors.secondary),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        returnRequested
                            ? 'Return Request Submitted'
                            : 'Submit Return Request',
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
