import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/theme/app_colors.dart';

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
    List<String> categoryOptions = selectedCategoryType == "Main Category"
        ? ["All", ...categories.keys]
        : ["All", ...categories.values.expand((items) => items).toList()];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.background),
        title: Text(
          "search.search_filter".tr(),
          style: TextStyle(
            color: AppColors.background,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    searchText = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: selectedSearchType == "Book Title"
                      ? "search.search_by_title".tr()
                      : selectedSearchType == "Author"
                      ? "search.search_by_author".tr()
                      : "search.search_by_category".tr(),
                  prefixIcon: const Icon(Icons.search),
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 25),

            Text(
              "search.search_by".tr(),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children:
                  [
                    {"value": "Book Title", "label": "search.book_title"},
                    {"value": "Author", "label": "search.author"},
                    {"value": "Category", "label": "search.category"},
                  ].map((type) {
                    final isSelected = selectedSearchType == type["value"];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedSearchType = type["value"]!;
                          selectedCategory = "All";
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.primary : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          type["label"]!.tr(),
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : AppColors.primary,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
            ),

            if (selectedSearchType == "Category") ...[
              const SizedBox(height: 25),

              Text(
                "search.category_type".tr(),
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 12),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children:
                    [
                      {
                        "value": "Main Category",
                        "label": "search.main_category",
                      },
                      {"value": "Subcategory", "label": "search.subcategory"},
                    ].map((type) {
                      final isSelected = selectedCategoryType == type["value"];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedCategoryType = type["value"]!;
                            selectedCategory = "All";
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primary
                                : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            type["label"]!.tr(),
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.primary,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
              ),

              const SizedBox(height: 25),

              Text(
                "home.categories".tr(),
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 12),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: categoryOptions.map((category) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: selectedCategory == category
                              ? AppColors.primary
                              : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          category == "All"
                              ? "common.all".tr()
                              : "search.categories.$category".tr(),
                          style: TextStyle(
                            color: selectedCategory == category
                                ? Colors.white
                                : AppColors.primary,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
