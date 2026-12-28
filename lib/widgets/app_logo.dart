import 'package:flutter/material.dart';
import 'package:library_system/core/constants/app_assets.dart';
import 'package:library_system/core/resources/app_sizes.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, double? size, double? radius});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSizes.size10),
      child: Image.asset(
        AppAssets.logo,
        width: AppSizes.size50,
        height: AppSizes.size50,
        fit: BoxFit.cover,
      ),
    );
  }
}
