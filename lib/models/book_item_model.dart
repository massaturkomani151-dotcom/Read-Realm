import 'package:library_system/core/constants/app_assets.dart';

class BookItem {
  final int id;
  final String title;
  final String author;
  final int price;
  final String imageUrl;

  BookItem({
    required this.id,
    required this.title,
    required this.author,
    required this.price,
    required this.imageUrl,
  });
}

final List<BookItem> sampleBooks = [
  BookItem(
    id: 1,
    title: 'Clean Code',
    author: 'Robert C. Martin',
    price: 12000,
    imageUrl: AppAssets.cleanCodeBookCover,
  ),

  BookItem(
    id: 2,
    title: 'The Pragmatic Programmer',
    author: 'Andrew Hunt',
    price: 15000,
    imageUrl: AppAssets.cleanCodeBookCover,
  ),

  BookItem(
    id: 3,
    title: 'Flutter Complete Guide',
    author: 'Academind',
    price: 18000,
    imageUrl: AppAssets.cleanCodeBookCover,
  ),
];
