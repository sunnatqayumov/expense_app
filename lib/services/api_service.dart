import '../models/expense.dart';

class ApiService {
  // 🔥 KEYIN: Firebase / REST API shu yerga ulanadi

  Future<void> sendExpense(Expense expense) async {
    // await http.post(...)
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<List<Expense>> fetchExpenses() async {
    return [];
  }
}