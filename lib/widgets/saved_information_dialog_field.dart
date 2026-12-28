
import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';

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
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
