import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/constants/app_assets.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/models/favorites_store.dart';
import 'package:library_system/pages/book_details_page.dart';
import 'package:library_system/pages/search_filter_page.dart';
import 'package:library_system/pages/sub_categories_page.dart';
import 'package:library_system/widgets/app_logo.dart';
import 'package:library_system/widgets/home_book_grid_card.dart';
import 'package:library_system/widgets/home_category_link.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

    @override

  

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(AppSizes.size10),
          child: Column(
            children: [
              // Header
              const SizedBox(height: AppSizes.size25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      AppLogo(),
                      const SizedBox(width: AppSizes.size10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            LocalsKeys.homeHello.tr(args: ['massa']),
                            style: TextStyle(
                              color: colors.onSurface,
                              fontSize: AppSizes.size18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      SizedBox(width: AppSizes.size15),
                      IconButton(
                        icon: Icon(
                          Icons.notifications_none,
                          color: colors.onSurface,
                          size: AppSizes.size24,
                        ),
                        onPressed: () {
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (context) => const NotificationsPage(),
                          //   ),
                          // );
                        },
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: AppSizes.size25),

              // Search Bar
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SearchFilterPage(),
                          ),
                        );
                      },
                      child: Container(
                        height: AppSizes.size50,
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSizes.size15,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.darkSurface
                              : AppColors.onPrimary,
                          borderRadius: BorderRadius.circular(AppSizes.size12),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.search,
                              color: isDark ? AppColors.gold : AppColors.grey2,
                            ),
                            SizedBox(width: AppSizes.size10),
                            Text(
                              LocalsKeys.searchSearchBooks.tr(),
                              style: TextStyle(
                                color: isDark
                                    ? AppColors.background
                                    : AppColors.grey2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: AppSizes.size12),
                  Container(
                    height: AppSizes.size50,
                    width: AppSizes.size50,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      borderRadius: BorderRadius.circular(AppSizes.size12),
                    ),
                    child: Icon(Icons.tune, color: colors.onPrimary),
                  ),
                ],
              ),

              SizedBox(height: AppSizes.size25),

              // Categories Title
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocalsKeys.homeCategories.tr(),
                    style: TextStyle(
                      fontSize: AppSizes.size18,
                      fontWeight: FontWeight.bold,
                      color: colors.onSurface,
                    ),
                  ),
                ],
              ),

              SizedBox(height: AppSizes.size15),

              // Categories List
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSizes.size20,
                        vertical: AppSizes.size10,
                      ),
                      decoration: BoxDecoration(
                        color: colors.primary,
                        borderRadius: BorderRadius.circular(AppSizes.size20),
                      ),
                      child: Text(
                        LocalsKeys.commonAll.tr(),
                        style: TextStyle(color: colors.onPrimary),
                      ),
                    ),
                    SizedBox(width: AppSizes.size10),
                    HomeCategoryLink(
                      label: LocalsKeys.homeScienceTechnology.tr(),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SubcategoriesPage(
                              categoryName: "Science & Technology",
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(width: AppSizes.size10),
                    HomeCategoryLink(
                      label: LocalsKeys.homeLiterature.tr(),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SubcategoriesPage(
                              categoryName: "Literature",
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(width: AppSizes.size10),
                    HomeCategoryLink(
                      label: LocalsKeys.homeHistoryHumanities.tr(),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SubcategoriesPage(
                              categoryName: "History & Humanities",
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(width: AppSizes.size10),
                    HomeCategoryLink(
                      label: LocalsKeys.homePersonalDevelopmentBusiness.tr(),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SubcategoriesPage(
                              categoryName: "Personal Development & Business",
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(width: AppSizes.size10),
                    HomeCategoryLink(
                      label: LocalsKeys.homeHobbiesArts.tr(),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SubcategoriesPage(
                              categoryName: "Hobbies & Arts",
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(width: AppSizes.size10),
                    HomeCategoryLink(
                      label: LocalsKeys.homeChildrenSection.tr(),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SubcategoriesPage(
                              categoryName: "Children's Section",
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              SizedBox(height: AppSizes.size25),

              // Available Books Title
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocalsKeys.homeAvailableBooks.tr(),
                    style: TextStyle(
                      fontSize: AppSizes.size18,
                      fontWeight: FontWeight.bold,
                      color: colors.onSurface,
                    ),
                  ),
                  // Text("See All", style: TextStyle(color: AppColors.secondary)),
                ],
              ),

              SizedBox(height: AppSizes.size15),

              // Books Grid
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 10,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSizes.size15,
                  mainAxisSpacing: AppSizes.size15,
                  childAspectRatio: 0.58,
                ),
                itemBuilder: (context, index) {
                  final book = FavoriteBook(
                    id: 'book_$index',
                    title: "Clean Code",
                    author: "Robert C. Martin",
                    category: "Programming",
                    imageUrl: AppAssets.cleanCodeBookCover,
                    price: "\$5",
                  );

                  return HomeBookGridCard(
                    book: book,
                    categoryLabel: LocalsKeys.homeProgramming.tr(),
                    copiesLabel: "10 Copies",
                    priceLabel: "\$5 ",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BookDetailsPage(
                            id: book.id,
                            name: book.title,
                            author: book.author,
                            category: book.category,
                            imagePath: book.imageUrl,
                            price: book.price,
                            description:
                                "A practical guide to writing clean and maintainable code.",
                            quantity: 10,
                            // maximumDuration: "14 days",
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
