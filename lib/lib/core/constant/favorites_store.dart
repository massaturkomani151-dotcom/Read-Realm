import 'package:flutter/foundation.dart';

class FavoriteBook {
  final String id;
  final String title;
  final String author;
  final String category;
  final String imageUrl;
  final String price;

  const FavoriteBook({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.imageUrl,
    required this.price,
  });
}

class FavoritesStore {
  static final ValueNotifier<List<FavoriteBook>> favorites =
      ValueNotifier<List<FavoriteBook>>([]);

  static bool isFavorite(String id) {
    return favorites.value.any((book) => book.id == id);
  }

  static void toggle(FavoriteBook book) {
    final updatedList = List<FavoriteBook>.from(favorites.value);

    if (updatedList.any((item) => item.id == book.id)) {
      updatedList.removeWhere((item) => item.id == book.id);
    } else {
      updatedList.add(book);
    }

    favorites.value = updatedList;
  }

  static void remove(String id) {
    favorites.value = favorites.value.where((book) => book.id != id).toList();
  }
}
