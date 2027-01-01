import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/models/favorites_store.dart';
import 'package:library_system/widgets/book_detail_metric_caard.dart';

class BookDetailsPage extends StatelessWidget {
  final String name;
  final String author;
  final String category;
  final String imagePath;
  final String price;
  final String description;
  final int quantity;
  // final String maximumDuration;
  final String id;

  const BookDetailsPage({
    super.key,
    required this.name,
    required this.author,
    required this.category,
    required this.imagePath,
    required this.price,
    required this.description,
    required this.quantity,
    // required this.maximumDuration,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.primary,
        elevation: AppSizes.size0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: AppColors.background),
        ),
        title: Text(
          LocalsKeys.bookDetails.tr(),
          style: TextStyle(
            color: AppColors.background,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.size15),
          child: Column(
            children: [
              const SizedBox(height: AppSizes.size15),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSizes.size15),
                child: Image.network(
                  imagePath,
                  width: AppSizes.size250,
                  height: AppSizes.size300,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: AppSizes.size15),
              Text(
                category,
                style: TextStyle(
                  fontSize: AppSizes.size18,
                  color: isDark ? AppColors.gold : AppColors.secondary,
                ),
              ),
              const SizedBox(height: AppSizes.size8),
              Text(
                name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: colors.onSurface,
                  fontSize: AppSizes.size21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppSizes.size5),
              Text(
                "${LocalsKeys.bookAuthor.tr()}: $author",
                style: TextStyle(
                  color: isDark ? AppColors.background : AppColors.grey2,
                  fontSize: AppSizes.size15,
                ),
              ),
              const SizedBox(height: AppSizes.size20),
              Row(
                children: [
                  Expanded(
                    child: BookDetailMetricCard(
                      icon: Icons.menu_book,
                      iconColor: colors.primary,
                      label: LocalsKeys.bookAvailableCopies.tr(),
                      value: "$quantity",
                    ),
                  ),
                  const SizedBox(width: AppSizes.size7),
                  Expanded(
                    child: BookDetailMetricCard(
                      icon: Icons.payments_outlined,
                      iconColor: isDark ? AppColors.gold : AppColors.secondary,
                      label: LocalsKeys.bookBorrowingFee.tr(),
                      value: price,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.size18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSizes.size15),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkSurface
                      : AppColors.whiteSurface,
                  borderRadius: BorderRadius.circular(AppSizes.size12),
                  border: Border.all(
                    color: isDark ? AppColors.darkOutline : AppColors.primary,
                    width: AppSizes.size1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.info_outline,
                              color: colors.primary,
                              size: AppSizes.size18,
                            ),
                            SizedBox(width: AppSizes.size8),
                            Text(
                              LocalsKeys.bookDescription.tr(),
                              style: TextStyle(
                                color: colors.onSurface,
                                fontWeight: FontWeight.bold,
                                fontSize: AppSizes.size21,
                              ),
                            ),
                          ],
                        ),
                        ValueListenableBuilder<List<FavoriteBook>>(
                          valueListenable: FavoritesStore.favorites,
                          builder: (context, favorites, child) {
                            final isFavorite = favorites.any(
                              (book) => book.id == id,
                            );
                            return IconButton(
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                              onPressed: () {
                                FavoritesStore.toggle(
                                  FavoriteBook(
                                    id: id,
                                    title: name,
                                    author: author,
                                    category: category,
                                    imageUrl: imagePath,
                                    price: price,
                                  ),
                                );
                              },
                              icon: Icon(
                                isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: isFavorite
                                    ? AppColors.error
                                    : colors.primary,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSizes.size10),
                    Text(
                      description,
                      style: TextStyle(
                        color: colors.onSurface,
                        fontSize: AppSizes.size16,
                        height: AppSizes.size1_5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSizes.size25),
              SizedBox(
                width: double.infinity,
                height: AppSizes.size48,
                child: ElevatedButton(
                  onPressed: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (context) {
                    //       return BorrowRequestPage();
                    //     },
                    //   ),
                    // );
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.size10),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: AppSizes.size21,
                        color: Colors.white,
                      ),
                      SizedBox(width: AppSizes.size8),
                      Text(
                        LocalsKeys.bookAddToBorrowingCart.tr(),
                        style: TextStyle(
                          fontSize: AppSizes.size20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.size15),
            ],
          ),
        ),
      ),
    );
  }
}
