import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/models/favorites_store.dart';
import 'package:library_system/pages/book_details_page.dart';
import 'package:library_system/pages/main_nav_page.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  Widget build(BuildContext context) {
    final favorites = FavoritesStore.favorites.value;
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.primary,
        elevation: AppSizes.size0,
        title: Text(
          LocalsKeys.favoritesMyFavorites.tr(),
          style: TextStyle(
            color: AppColors.background,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.background),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => MainNavBarPage()),
            );
          },
        ),
      ),
      body: favorites.isEmpty
          ? Center(
              child: Text(
                LocalsKeys.favoritesNoFavorites.tr(),
                style: TextStyle(
                  fontSize: AppSizes.size20,
                  color: colors.onSurface,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: AppSizes.size20),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final book = favorites[index];

                return Card(
                  child: ListTile(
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
                    leading: Image.network(
                      book.imageUrl,
                      width: AppSizes.size60,
                      height: AppSizes.size80,
                      fit: BoxFit.cover,
                    ),
                    title: Text(
                      book.title,
                      style: TextStyle(
                        fontSize: AppSizes.size20,
                        color: colors.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      "${book.author}\n${book.category}\n${book.price}",
                      style: TextStyle(
                        color: isDark ? AppColors.background : AppColors.grey2,
                      ),
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        setState(() {
                          FavoritesStore.remove(book.id);
                        });
                      },
                      icon: const Icon(Icons.favorite, color: AppColors.error),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
