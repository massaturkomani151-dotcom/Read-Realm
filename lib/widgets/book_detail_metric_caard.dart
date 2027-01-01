import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';

class BookDetailMetricCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const BookDetailMetricCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: AppSizes.size75,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.whiteSurface,
        borderRadius: BorderRadius.circular(AppSizes.size12),
        border: Border.all(
          color: isDark ? AppColors.darkOutline : Colors.black12,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor, size: AppSizes.size18),
          Text(label, style: TextStyle(fontSize: AppSizes.size15)),
          Text(
            value,
            style: TextStyle(
              color: isDark ? AppColors.background : AppColors.grey2,
              fontWeight: FontWeight.bold,
              fontSize: AppSizes.size12,
            ),
          ),
        ],
      ),
    );
  }
}
