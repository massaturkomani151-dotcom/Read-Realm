import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/widgets/category_filter_chip.dart';

class SearchFilterPage extends StatefulWidget {
  const SearchFilterPage({super.key});

  @override
  State<SearchFilterPage> createState() => _SearchFilterPageState();
}

class _SearchFilterPageState extends State<SearchFilterPage> {
  String searchText = "";

  String selectedSearchType = "Book Title";

  String selectedCategoryType = "Main Category";

  String selectedCategory = "All";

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
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    List<String> categoryOptions = selectedCategoryType == "Main Category"
        ? ["All", ...categories.keys]
        : ["All", ...categories.values.expand((items) => items).toList()];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: AppSizes.size0,
        iconTheme: const IconThemeData(color: AppColors.background),
        title: Text(
          LocalsKeys.searchFilter.tr(),
          style: TextStyle(
            color: AppColors.background,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(AppSizes.size20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              Container(
                height: AppSizes.size50,
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkSurface
                      : AppColors.whiteSurface,
                  borderRadius: BorderRadius.circular(AppSizes.size12),
                ),
                child: TextField(
                  style: TextStyle(color: colors.onSurface),
                  onChanged: (value) {
                    setState(() {
                      searchText = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: selectedSearchType == "Book Title"
                        ? LocalsKeys.searchByTitle.tr()
                        : selectedSearchType == "Author"
                        ? LocalsKeys.searchByAuthor.tr()
                        : LocalsKeys.searchByCategory.tr(),
                    hintStyle: TextStyle(
                      color: isDark ? AppColors.background : AppColors.grey2,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: isDark ? AppColors.onPrimary : AppColors.primary,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),

              const SizedBox(height: AppSizes.size25),

              Text(
                LocalsKeys.searchBy.tr(),
                style: TextStyle(
                  fontSize: AppSizes.size18,
                  fontWeight: FontWeight.bold,
                  color: colors.onSurface,
                ),
              ),

              const SizedBox(height: AppSizes.size12),

              Wrap(
                spacing: AppSizes.size10,
                runSpacing: AppSizes.size10,
                children:
                    [
                      {
                        "value": "Book Title",
                        "label": LocalsKeys.searchBookTitle,
                      },
                      {"value": "Author", "label": LocalsKeys.searchAuthor},
                      {"value": "Category", "label": LocalsKeys.searchCategory},
                    ].map((type) {
                      final isSelected = selectedSearchType == type["value"];
                      return CategoryFilterChip(
                        label: type["label"]!.tr(),
                        selected: isSelected,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSizes.size18,
                          vertical: AppSizes.size10,
                        ),
                        onTap: () {
                          setState(() {
                            selectedSearchType = type["value"]!;
                            selectedCategory = "All";
                          });
                        },
                      );
                    }).toList(),
              ),

              if (selectedSearchType == "Category") ...[
                const SizedBox(height: AppSizes.size25),

                Text(
                  LocalsKeys.searchCategoryType.tr(),
                  style: TextStyle(
                    fontSize: AppSizes.size18,
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),

                const SizedBox(height: AppSizes.size12),

                Wrap(
                  spacing: AppSizes.size10,
                  runSpacing: AppSizes.size10,
                  children:
                      [
                        {
                          "value": "Main Category",
                          "label": LocalsKeys.searchMainCategory,
                        },
                        {
                          "value": "Subcategory",
                          "label": LocalsKeys.searchSubcategory,
                        },
                      ].map((type) {
                        final isSelected =
                            selectedCategoryType == type["value"];
                        return CategoryFilterChip(
                          label: type["label"]!.tr(),
                          selected: isSelected,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSizes.size18,
                            vertical: AppSizes.size10,
                          ),
                          onTap: () {
                            setState(() {
                              selectedCategoryType = type["value"]!;
                              selectedCategory = "All";
                            });
                          },
                        );
                      }).toList(),
                ),

                const SizedBox(height: AppSizes.size25),

                Text(
                  LocalsKeys.homeCategories.tr(),
                  style: TextStyle(
                    fontSize: AppSizes.size18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.onSurface,
                  ),
                ),

                const SizedBox(height: AppSizes.size12),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: categoryOptions.map((category) {
                      return CategoryFilterChip(
                        label: category == "All"
                            ? LocalsKeys.commonAll.tr()
                            : "search.categories.$category".tr(),
                        selected: selectedCategory == category,
                        margin: const EdgeInsets.only(right: AppSizes.size10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSizes.size18,
                          vertical: AppSizes.size10,
                        ),
                        onTap: () {
                          setState(() {
                            selectedCategory = category;
                          });
                        },
                      );
                    }).toList(),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
