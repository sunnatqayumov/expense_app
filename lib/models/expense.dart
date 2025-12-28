import 'category.dart';

class Expense {
  final String id;
  final int amount;
  final Category category;
  final DateTime date;

  Expense({
    required this.id,
    required this.amount,
    required this.category,
    DateTime? date,
  }) : date = date ?? DateTime.now();

  String get dateText =>
      "${date.day}.${date.month}.${date.year}";
}