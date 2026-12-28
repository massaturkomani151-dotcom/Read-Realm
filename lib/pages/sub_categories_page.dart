import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/widgets/category_filter_chip.dart';

class SubcategoriesPage extends StatefulWidget {
  final String categoryName;

  const SubcategoriesPage({super.key, required this.categoryName});

  @override
  State<SubcategoriesPage> createState() => _SubcategoriesScreenState();
}

class _SubcategoriesScreenState extends State<SubcategoriesPage> {
  String selectedSubcategory = "All";

  final Map<String, List<String>> categories = {
    "Science & Technology": [
      "Programming & Web Development",
      "Artificial Intelligence & Data Science",
      "Mathematics & Statistics",
      "Physics & Natural Sciences",
      "Networking & Cybersecurity",
    ],
    "Literature": [
      "Novels",
      "Poetry",
      "Prose & Reflections",
      "Short Stories",
      "Literary Criticism & Rhetoric",
    ],
    "History & Humanities": [
      "History & Civilizations",
      "Philosophy & Psychology",
      "Sociology",
      "Biographies & Memoirs",
    ],
    "Personal Development & Business": [
      "Self-Development & Habits",
      "Business & Project Management",
      "Economics & Marketing",
      "Communication & Leadership",
    ],
    "Hobbies & Arts": [
      "Arts & Design",
      "Music",
      "Cooking & Culinary Arts",
      "Health & Fitness",
      "Travel & Adventures",
    ],
    "Children's Section": [
      "Illustrated Children's Books",
      "Educational Books for Kids",
    ],
  };

  @override
  Widget build(BuildContext context) {
    List<String> subcategories = categories[widget.categoryName] ?? [];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: AppSizes.size0,
        iconTheme: const IconThemeData(color: AppColors.background),
        title: Text(
         "search.categories.${widget.categoryName}".tr(), 
          style: const TextStyle(
            color: AppColors.background,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSizes.size15),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ["All", ...subcategories].map((subcategory) {
                final String displayLabel = subcategory == "All"
                    ? LocalsKeys.commonAll.tr() : "search.categories.$subcategory".tr();
                return CategoryFilterChip(
                  label: displayLabel,
                  selected: selectedSubcategory == subcategory,
                  margin: const EdgeInsets.only(left: AppSizes.size15),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.size20,
                    vertical: AppSizes.size10,
                  ),
                  onTap: () {
                    setState(() {
                      selectedSubcategory = subcategory;
                    });
                  },
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
