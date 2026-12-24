class BookModel {
  final String id;
  final String name;
  final String author;
  final String category;
  final String image_path;
  final String price;
  final String description;
  final int quantity;
  // final String maximumDuration;

  const BookModel({
    required this.id,
    required this.name,
    required this.author,
    required this.category,
    required this.image_path,
    required this.price,
    required this.description,
    required this.quantity,
    // required this.maximumDuration,
  });
}
