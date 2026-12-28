import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';

class OrderPriceSummary extends StatelessWidget {
  final String bookCountLabel;
  final String bookCount;
  final String totalPriceLabel;
  final String totalPrice;
  final bool showDivider;

  const OrderPriceSummary({
    super.key,
    required this.bookCountLabel,
    required this.bookCount,
    required this.totalPriceLabel,
    required this.totalPrice,
    this.showDivider = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = Theme.of(context).colorScheme;
    return Card(
      margin: EdgeInsets.zero,

      child: Padding(
        padding: const EdgeInsets.all(AppSizes.size18),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  bookCountLabel,
                  style: TextStyle(
                    color: isDark ? AppColors.background : AppColors.grey2,
                  ),
                ),
                Text(
                  bookCount,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),
              ],
            ),
            if (showDivider)
              const Divider(height: AppSizes.size25)
            else
              const SizedBox(height: AppSizes.size14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  totalPriceLabel,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: AppSizes.size17,
                    color: colors.onSurface,
                  ),
                ),
                Text(
                  totalPrice,
                  style: TextStyle(
                    fontSize: AppSizes.size18,
                    fontWeight: FontWeight.bold,
                    color: colors.primary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
