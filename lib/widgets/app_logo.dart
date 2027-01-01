import 'package:flutter/material.dart';
import 'package:library_system/core/constants/app_assets.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, double? size, double? radius});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.size50,
      height: AppSizes.size50,
      padding: EdgeInsets.all(AppSizes.size4),
      decoration: BoxDecoration(
        color: AppColors.whiteSurface,
        borderRadius: BorderRadius.circular(AppSizes.size12),
        border: Border.all(color: AppColors.primary, width: AppSizes.size2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSizes.size8),
        child: Image.asset(AppAssets.logo, fit: BoxFit.contain),
      ),
    );
  }
}
