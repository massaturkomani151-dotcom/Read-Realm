import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/pages/extend_return_page.dart';
import '../models/borrow_order_model.dart';

class OrderDetailsStatusPage extends StatelessWidget {
  final BorrowOrder order;

  const OrderDetailsStatusPage({super.key, required this.order});

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Color getStatusColor(String status, bool isDark) {
    switch (status.toLowerCase()) {
      case 'approved':
      case 'completed':
        return AppColors.success;

      case 'rejected':
      case 'cancelled':
        return AppColors.error;

      default:
        return isDark ? AppColors.border : AppColors.tertiary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.primary,
        foregroundColor: isDark ? AppColors.background : AppColors.onPrimary,
        title: const Text(
          'Order Details',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.size20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Status
            const OrderDetailSectionTitle(title: 'Order Status'),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSizes.size18),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.whiteSurface,
                borderRadius: BorderRadius.circular(AppSizes.size16),
                border: Border.all(
                  color: isDark ? AppColors.darkOutline : AppColors.outline,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.local_shipping_outlined,
                    color: isDark ? AppColors.gold : AppColors.primary,
                    size: AppSizes.size28,
                  ),
                  const SizedBox(width: AppSizes.size12),
                  Expanded(
                    child: Text(
                      order.status,
                      style: TextStyle(
                        color: getStatusColor(order.status, isDark),
                        fontSize: AppSizes.size17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSizes.size25),

            // Book Details
            const OrderDetailSectionTitle(title: 'Book Details'),

            ...order.books.map(
              (book) => Container(
                margin: const EdgeInsets.only(bottom: AppSizes.size12),
                padding: const EdgeInsets.all(AppSizes.size12),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkSurface
                      : AppColors.whiteSurface,
                  borderRadius: BorderRadius.circular(AppSizes.size16),
                  border: Border.all(
                    color: isDark ? AppColors.darkOutline : AppColors.outline,
                  ),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppSizes.size10),
                      child: Image.asset(
                        book.imageUrl,
                        width: AppSizes.size75,
                        height: AppSizes.size100,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: AppSizes.size75,
                            height: AppSizes.size100,
                            color: isDark
                                ? AppColors.darkBackground
                                : AppColors.surfaceContainer,
                            child: Icon(
                              Icons.menu_book,
                              size: AppSizes.size35,
                              color: isDark
                                  ? AppColors.gold
                                  : AppColors.primary,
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
                            book.title,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: AppSizes.size16,
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(height: AppSizes.size5),
                          Text(
                            book.author,
                            style: TextStyle(
                              color: isDark
                                  ? AppColors.white1
                                  : AppColors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: AppSizes.size8),
                          Text(
                            '${book.price}',
                            style: TextStyle(
                              color: isDark
                                  ? AppColors.gold
                                  : AppColors.secondary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: AppSizes.size5),
                          Text(
                            'Return Date: ${formatDate(order.returnDates[book.id]!)}',
                            style: TextStyle(
                              fontSize: AppSizes.size12,
                              color: isDark
                                  ? AppColors.white1
                                  : AppColors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: AppSizes.size10),

                          // Extend / Return Button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ExtendReturnPage(
                                      book: book,
                                      currentReturnDate:
                                          order.returnDates[book.id]!,
                                    ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isDark
                                    ? AppColors.gold
                                    : AppColors.primary,
                                foregroundColor: isDark
                                    ? AppColors.primary
                                    : AppColors.onPrimary,
                                padding: const EdgeInsets.symmetric(
                                  vertical: AppSizes.size12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppSizes.size10,
                                  ),
                                ),
                              ),
                              child: Text('order.extend_return_book'.tr()),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSizes.size15),

            // Delivery Address
            const OrderDetailSectionTitle(title: 'Delivery Address'),

            OrderDetailInfoCard(
              icon: Icons.location_on_outlined,
              title: 'order.delivery_address'.tr(),
              value: order.deliveryAddress,
            ),

            const SizedBox(height: AppSizes.size20),

            // Payment Information
            const OrderDetailSectionTitle(title: 'Payment Information'),

            OrderDetailInfoCard(
              icon: Icons.payment_outlined,
              title: 'order.payment_method'.tr(),
              value: order.paymentMethod,
            ),

            const SizedBox(height: AppSizes.size20),

            // Order Date
            const OrderDetailSectionTitle(title: 'Order Date'),

            OrderDetailInfoCard(
              icon: Icons.calendar_today_outlined,
              title: 'order.order_date'.tr(),
              value: formatDate(order.orderDate),
            ),

            const SizedBox(height: AppSizes.size20), // Total Price
            OrderDetailInfoCard(
              icon: Icons.receipt_long_outlined,
              title: 'borrow.total_price'.tr(),
              value: '${order.totalPrice}',
            ),
            const SizedBox(height: AppSizes.size20),
          ],
        ),
      ),
    );
  }
}

class OrderDetailSectionTitle extends StatelessWidget {
  final String title;
  const OrderDetailSectionTitle({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.size12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: AppSizes.size18,
          fontWeight: FontWeight.bold,
          color: isDark ? AppColors.gold : AppColors.primary,
        ),
      ),
    );
  }
}

class OrderDetailInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  const OrderDetailInfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });
  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.size16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.whiteSurface,
        borderRadius: BorderRadius.circular(AppSizes.size14),
        border: Border.all(
          color: isDark ? AppColors.darkOutline : AppColors.outline,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: isDark ? AppColors.gold : AppColors.secondary,
            size: AppSizes.size25,
          ),
          const SizedBox(width: AppSizes.size12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: isDark
                        ? AppColors.white1
                        : AppColors.onSurfaceVariant,
                    fontSize: AppSizes.size13,
                  ),
                ),
                const SizedBox(height: AppSizes.size5),
                Text(
                  value,
                  style: TextStyle(
                    color: colors.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
