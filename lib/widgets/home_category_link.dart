import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';

class HomeCategoryLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const HomeCategoryLink({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.size20,
          vertical: AppSizes.size10,
        ),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.background,
          borderRadius: BorderRadius.circular(AppSizes.size20),
          border: isDark
              ? Border.all(color: AppColors.darkOutline)
              : Border.all(color: AppColors.border),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: colors.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
