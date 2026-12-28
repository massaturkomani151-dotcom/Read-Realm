import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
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
        return AppColors.gold;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.background,

        title: Text(
          LocalsKeys.navigationMyRequests.tr(),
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
            Tab(text: LocalsKeys.orderActiveRequests.tr()),
            Tab(text: LocalsKeys.orderBorrowingArchive.tr()),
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
    final colors = Theme.of(context).colorScheme;
    if (ordersList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.library_books_outlined,
              size: AppSizes.size65,
              color: AppColors.tertiary.withValues(alpha: 0.6),
            ),

            const SizedBox(height: AppSizes.size16),

            Text(
              LocalsKeys.orderNoOrdersFound.tr(),
              style: TextStyle(
                fontSize: AppSizes.size18,
                fontWeight: FontWeight.bold,
                color: AppColors.onSurface,
              ),
            ),

            const SizedBox(height: AppSizes.size8),

            Text(
              LocalsKeys.orderEmptySubtitle.tr(),
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.onSurface),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSizes.size16),

      itemCount: ordersList.length,

      itemBuilder: (context, index) {
        final order = ordersList[index];
        return buildOrderCard(order);
      },
    );
  }

  // Build one order card.
  Widget buildOrderCard(BorrowOrder order) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.size16),

      child: Padding(
        padding: const EdgeInsets.all(AppSizes.size16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Order number and status.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Text(
                  '${LocalsKeys.orderNumber.tr()} #${order.id}',
                  style: TextStyle(
                    fontSize: AppSizes.size16,
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.size10,
                    vertical: AppSizes.size6,
                  ),

                  decoration: BoxDecoration(
                    color: getStatusColor(order.status).withValues(alpha: 0.12),

                    borderRadius: BorderRadius.circular(AppSizes.size20),
                  ),

                  child: Text(
                    order.status,
                    style: TextStyle(
                      color: getStatusColor(order.status),
                      fontWeight: FontWeight.bold,
                      fontSize: AppSizes.size12,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSizes.size12),

            // Order date.
            Row(
              children: [
                const Icon(
                  Icons.calendar_today,
                  size: AppSizes.size16,
                  color: AppColors.primary,
                ),

                const SizedBox(width: AppSizes.size8),

                Text(
                  '${LocalsKeys.orderOrderDate.tr()}: ${formatDate(order.orderDate)}',
                  style: const TextStyle(
                    color: AppColors.onSurface,
                    fontSize: AppSizes.size13,
                  ),
                ),
              ],
            ),

            const Divider(height: AppSizes.size24),

            Text(
              LocalsKeys.orderBorrowedBooks.tr(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: colors.onSurface,
                fontSize: AppSizes.size15,
              ),
            ),

            const SizedBox(height: AppSizes.size10),

            // Books list.
            ...order.books.map((book) {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSizes.size8),

                child: Row(
                  children: [
                    Icon(
                      Icons.menu_book,
                      color: colors.primary,
                      size: AppSizes.size20,
                    ),

                    const SizedBox(width: AppSizes.size10),

                    Expanded(
                      child: Text(
                        book.title,
                        style: TextStyle(color: colors.onSurface),
                      ),
                    ),

                    Text(
                      '${order.totalPrice} ${LocalsKeys.orderCurrency.tr()}',
                      style: TextStyle(
                        color: colors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            }),

            const Divider(height: AppSizes.size24),

            // Total price.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocalsKeys.borrowTotalPrice.tr(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),

                Text(
                  '${order.totalPrice} ${LocalsKeys.orderCurrency.tr()}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: AppSizes.size17,
                    color: colors.primary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSizes.size16),

            // View details button.
            SizedBox(
              width: double.infinity,
              height: AppSizes.size45,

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
                  foregroundColor: colors.primary,
                  side: BorderSide(color: colors.primary),
                ),
                child: Text(
                  LocalsKeys.orderViewDetails.tr(),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
