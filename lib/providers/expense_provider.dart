import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../models/category.dart';

class ExpenseProvider extends ChangeNotifier {
  final List<Expense> _expenses = [];

  List<Expense> get expenses => _expenses;

  int get total =>
      _expenses.fold(0, (sum, e) => sum + e.amount);

  void addExpense(int amount, Category category) {
    final expense = Expense(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      amount: amount,
      category: category,
      date: DateTime.now(),
    );

    _expenses.add(expense);
    notifyListeners();
  }


  void deleteExpenseById(String id) {
    _expenses.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void updateExpense(Expense expense, int newAmount) {
    final index = _expenses.indexWhere((e) => e.id == expense.id);
    if (index != -1) {
      _expenses[index] = Expense(
        id: expense.id,
        amount: newAmount,
        category: expense.category,
        date: expense.date,
      );
      notifyListeners();
    }
  }
  Map<String, int> monthlyTotals() {
    final Map<String, int> data = {};

    for (final e in _expenses) {
      final key = "${e.date.year}-${e.date.month.toString().padLeft(2, '0')}";
      data[key] = (data[key] ?? 0) + e.amount;
    }

    return data;
  }
}