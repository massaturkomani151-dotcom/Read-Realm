import 'package:flutter/material.dart';
import 'package:library_system/lib/core/theme/app_colors.dart';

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
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.background),
        title: Text(
          widget.categoryName,
          style: const TextStyle(
            color: AppColors.background,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 15),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ["All", ...subcategories].map((subcategory) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedSubcategory = subcategory;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(left: 15),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: selectedSubcategory == subcategory
                          ? AppColors.primary
                          : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      subcategory,
                      style: TextStyle(
                        color: selectedSubcategory == subcategory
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
      ),
    );
  }
}
