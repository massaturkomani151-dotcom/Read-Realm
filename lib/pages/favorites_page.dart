import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/models/favorites_store.dart';
import 'package:library_system/pages/book_details_Page.dart';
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

    return Scaffold(
      backgroundColor: AppColors.background,
      // appBar: AppBar(
      //   backgroundColor: AppColors.primary,
      //   elevation: 0,
      //   iconTheme: const IconThemeData(color: AppColors.background),
      //   title: Text(
      //     "favorites.my_favorites".tr(),
      //     style: TextStyle(
      //       color: AppColors.background,
      //       fontWeight: FontWeight.bold,
      //     ),
      //   ),
      // ),
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: Text(
          "favorites.my_favorites".tr(),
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
                "favorites.no_favorites".tr(),
                style: TextStyle(fontSize: 20, color: AppColors.primary),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 20),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final book = favorites[index];

                return Card(
                  color: Colors.white,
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
                            image_path: book.imageUrl,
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
                      width: 60,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                    title: Text(
                      book.title,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      "${book.author}\n${book.category}\n${book.price}",
                      style: const TextStyle(color: Colors.grey),
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        setState(() {
                          FavoritesStore.remove(book.id);
                        });
                      },
                      icon: const Icon(Icons.favorite, color: Colors.red),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
