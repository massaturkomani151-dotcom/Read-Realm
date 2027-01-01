import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';

class CategoryFilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry padding;

  const CategoryFilterChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.margin = EdgeInsets.zero,
    this.padding = const EdgeInsets.symmetric(
      horizontal: AppSizes.size18,
      vertical: AppSizes.size10,
    ),
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color bgColor = selected
        ? (isDark ? AppColors.gold : AppColors.primary)
        : (isDark ? AppColors.darkSurface : AppColors.background);
    final Color textColor = selected
        ? (isDark ? AppColors.primary : AppColors.onPrimary)
        : (isDark ? AppColors.background : AppColors.primary);

    return InkWell(
      onTap: onTap,
      child: Container(
        margin: margin,
        padding: padding,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(AppSizes.size20),
          border: !selected
              ? Border.all(
                  color: isDark ? AppColors.darkOutline : AppColors.border,
                )
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(color: textColor, fontWeight: FontWeight.normal),
        ),
      ),
    );
  }
}
