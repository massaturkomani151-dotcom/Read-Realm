import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';

class DefaultBadge extends StatelessWidget {
  const DefaultBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.size10,
        vertical: AppSizes.size5,
      ),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(AppSizes.size20),
      ),
      child: Text(
        LocalsKeys.commonDefault.tr(),
        style: TextStyle(
          color: colors.onPrimary,
          fontSize: AppSizes.size11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
