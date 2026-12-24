import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/pages/order_details_status_page.dart';

import '../models/borrow_order_model.dart';

class MyOrdersArchivePage extends StatefulWidget {
  final List<BorrowOrder>? orders;

  const MyOrdersArchivePage({super.key, this.orders});

  @override
  State<MyOrdersArchivePage> createState() => _MyOrdersArchivePageState();
}

class _MyOrdersArchivePageState extends State<MyOrdersArchivePage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  late List<BorrowOrder> orders;

  @override
  void initState() {
    super.initState();

    orders = widget.orders ?? sampleOrders;

    tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  // Check whether the order is archived.
  bool isArchived(BorrowOrder order) {
    final status = order.status.toLowerCase();

    return status == 'completed' ||
        status == 'returned' ||
        status == 'cancelled';
  }

  // Get active orders.
  List<BorrowOrder> get activeOrders {
    return orders.where((order) => !isArchived(order)).toList();
  }

  // Get archived orders.
  List<BorrowOrder> get archivedOrders {
    return orders.where((order) => isArchived(order)).toList();
  }

  // Format order date.
  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // Get status color.
  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
      case 'returned':
        return AppColors.success;

      case 'cancelled':
        return AppColors.error;

      case 'approved':
      case 'pending':
        return AppColors.tertiary;

      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.background,

        title: const Text(
          'My Requests',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.background,
          ),
        ),

        bottom: TabBar(
          controller: tabController,
          indicatorColor: AppColors.background,
          labelColor: AppColors.background,

          unselectedLabelColor: AppColors.background.withValues(alpha: 0.7),

          tabs: [
            Tab(text: 'order.active_requests'.tr()),
            Tab(text: 'order.borrowing_archive'.tr()),
          ],
        ),
      ),

      body: TabBarView(
        controller: tabController,

        children: [
          buildOrdersList(activeOrders),
          buildOrdersList(archivedOrders),
        ],
      ),
    );
  }

  // Build orders list.
  Widget buildOrdersList(List<BorrowOrder> ordersList) {
    if (ordersList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.library_books_outlined,
              size: 65,
              color: AppColors.tertiary.withValues(alpha: 0.6),
            ),

            const SizedBox(height: 16),

            const Text(
              'No Orders Found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Your borrowing requests will appear here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.onSurfaceVariant),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),

      itemCount: ordersList.length,

      itemBuilder: (context, index) {
        final order = ordersList[index];
        return buildOrderCard(order);
      },
    );
  }

  // Build one order card.
  Widget buildOrderCard(BorrowOrder order) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      color: AppColors.background,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: AppColors.outline),
      ),

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Order number and status.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Text(
                  'Order #${order.id}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),

                  decoration: BoxDecoration(
                    color: getStatusColor(order.status).withValues(alpha: 0.12),

                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Text(
                    order.status,
                    style: TextStyle(
                      color: getStatusColor(order.status),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Order date.
            Row(
              children: [
                const Icon(
                  Icons.calendar_today,
                  size: 16,
                  color: AppColors.tertiary,
                ),

                const SizedBox(width: 8),

                Text(
                  'Order Date: ${formatDate(order.orderDate)}',
                  style: const TextStyle(
                    color: AppColors.onSurfaceVariant,
                    fontSize: 13,
                  ),
                ),
              ],
            ),

            const Divider(height: 24),

            const Text(
              'Borrowed Books',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 10),

            // Books list.
            ...order.books.map((book) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),

                child: Row(
                  children: [
                    const Icon(
                      Icons.menu_book,
                      color: AppColors.tertiary,
                      size: 20,
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Text(
                        book.title,
                        style: const TextStyle(color: AppColors.onSurface),
                      ),
                    ),

                    Text(
                      '${book.price} SYP',
                      style: const TextStyle(
                        color: AppColors.secondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            }),

            const Divider(height: 24),

            // Total price.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Price',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),

                Text(
                  '${order.totalPrice} SYP',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: AppColors.secondary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // View details button.
            SizedBox(
              width: double.infinity,
              height: 45,

              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          OrderDetailsStatusPage(order: order),
                    ),
                  );
                },

                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.primary),
                ),
                child: const Text(
                  'View Details',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
