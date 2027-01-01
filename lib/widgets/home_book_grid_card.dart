import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/models/favorites_store.dart';

class HomeBookGridCard extends StatelessWidget {
  final FavoriteBook book;
  final String categoryLabel;
  final String copiesLabel;
  final String priceLabel;
  final VoidCallback onTap;

  const HomeBookGridCard({
    super.key,
    required this.book,
    required this.categoryLabel,
    required this.copiesLabel,
    required this.priceLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.whiteSurface,
          borderRadius: BorderRadius.circular(AppSizes.size20),
          border: isDark ? Border.all(color: AppColors.darkOutline) : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: AppSizes.size5,
              offset: Offset(AppSizes.size0, AppSizes.size2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppSizes.size15),
                    child: Image.network(
                      book.imageUrl,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: colors.surface,
                          child: Icon(
                            Icons.menu_book,
                            size: AppSizes.size60,
                            color: colors.primary,
                          ),
                        );
                      },
                    ),
                  ),
                  PositionedDirectional(
                    top: AppSizes.size8,
                    end: AppSizes.size8,
                    child: ValueListenableBuilder<List<FavoriteBook>>(
                      valueListenable: FavoritesStore.favorites,
                      builder: (context, favorites, child) {
                        final isFavorite = favorites.any(
                          (favorite) => favorite.id == book.id,
                        );

                        return Container(
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.darkSurface
                                : AppColors.whiteSurface,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: AppSizes.size35,
                              minHeight: AppSizes.size35,
                            ),
                            onPressed: () => FavoritesStore.toggle(book),
                            icon: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: isFavorite
                                  ? AppColors.error
                                  : (isDark
                                        ? AppColors.gold
                                        : AppColors.secondary),
                              size: AppSizes.size20,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(AppSizes.size10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    categoryLabel,
                    style: TextStyle(
                      color: isDark ? AppColors.gold : AppColors.tertiary,
                      fontSize: AppSizes.size11,
                    ),
                  ),
                  SizedBox(height: AppSizes.size5),
                  Text(
                    book.title,
                    style: TextStyle(
                      color: colors.onSurface,
                      fontWeight: FontWeight.bold,
                      fontSize: AppSizes.size14,
                    ),
                  ),
                  SizedBox(height: AppSizes.size5),
                  Text(
                    book.author,
                    style: TextStyle(
                      color: isDark ? AppColors.background : AppColors.grey2,
                      fontSize: AppSizes.size12,
                    ),
                  ),
                  SizedBox(height: AppSizes.size10),
                  Divider(
                    color: isDark ? AppColors.darkOutline : Colors.black12,
                    thickness: AppSizes.size1,
                    height: AppSizes.size1,
                  ),
                  SizedBox(height: AppSizes.size10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            LocalsKeys.bookAvailable.tr(),
                            style: TextStyle(
                              color: isDark
                                  ? AppColors.background
                                  : AppColors.grey2,
                              fontSize: AppSizes.size10,
                            ),
                          ),
                          Text(
                            copiesLabel,
                            style: TextStyle(
                              color: colors.onSurface,
                              fontWeight: FontWeight.bold,
                              fontSize: AppSizes.size11,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            LocalsKeys.bookBorrowingFee.tr(),
                            style: TextStyle(
                              color: isDark
                                  ? AppColors.background
                                  : AppColors.grey2,
                              fontSize: AppSizes.size10,
                            ),
                          ),
                          Text(
                            priceLabel,
                            style: TextStyle(
                              color: colors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: AppSizes.size11,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
