import 'book_item_model.dart';

class BorrowOrder {
  final int id;
  final List<BookItem> books;
  final DateTime orderDate;
  final Map<int, DateTime> returnDates;
  final String deliveryAddress;
  final String paymentMethod;
  final double totalPrice;
  final String status;

  BorrowOrder({
    required this.id,
    required this.books,
    required this.orderDate,
    required this.returnDates,
    required this.deliveryAddress,
    required this.paymentMethod,
    required this.totalPrice,
    required this.status,
  });
}

// Sample orders for testing.
final List<BorrowOrder> sampleOrders = [
  BorrowOrder(
    id: 1001,
    books: [
      sampleBooks[0],
      sampleBooks[1],
    ],
    orderDate: DateTime(2026, 12, 18),
    returnDates: {
      1: DateTime(2026, 12, 26),
      2: DateTime(2026, 12, 28),
    },
    deliveryAddress: 'Damascus, Syria',
    paymentMethod: 'Cash on Delivery',
    totalPrice: 27000.0,
    status: 'Pending',
  ),

  BorrowOrder(
    id: 1002,
    books: [
      sampleBooks[2],
    ],
    orderDate: DateTime(2026, 11, 20),
    returnDates: {
      3: DateTime(2026, 12, 30),
    },
    deliveryAddress: 'Damascus, Syria',
    paymentMethod: 'Cash on Delivery',
    totalPrice: 18000.0,
    status: 'Completed',
  ),
];