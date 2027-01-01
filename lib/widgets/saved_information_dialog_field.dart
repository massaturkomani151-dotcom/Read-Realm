import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';

class SavedInformationDialogField extends StatelessWidget {
  final TextEditingController controller;
  final String label;

  const SavedInformationDialogField({
    super.key,
    required this.controller,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.size12),
      child: TextField(
        controller: controller,
        style: TextStyle(color: colors.onSurface),
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: AppColors.whiteSurface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.size12),
            borderSide: const BorderSide(color: AppColors.border, width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.size12),
            borderSide: const BorderSide(color: AppColors.border, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.size12),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),
      ),
    );
  }
}
