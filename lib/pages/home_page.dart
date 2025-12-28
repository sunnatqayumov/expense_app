import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';
import '../models/category.dart';
import '../models/expense.dart';
import '../widgets/expense_card.dart';
import '../widgets/category_chip.dart';
import 'stats_page.dart';

class HomePage extends StatefulWidget {
  final bool isDark;
  final Function(bool) onThemeChanged;

  const HomePage({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final controller = TextEditingController();
  Category selected = categories.first;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Expense Tracker"),
        actions: [
          IconButton(
            icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => widget.onThemeChanged(!widget.isDark),
          ),
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StatsPage()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Jami: ${provider.total} so‘m",
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),

            Wrap(
              spacing: 8,
              children: categories.map((c) {
                return CategoryChip(
                  category: c,
                  selected: c == selected,
                  onTap: () => setState(() => selected = c),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Xarajat summasi",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    final v = int.tryParse(controller.text);
                    if (v != null) {
                      provider.addExpense(v, selected);
                      controller.clear();
                    }
                  },
                  child: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Expanded(
              child: ListView.builder(
                itemCount: provider.expenses.length,
                itemBuilder: (_, i) {
                  final Expense e = provider.expenses[i];
                  return ExpenseCard(
                    key: ValueKey(e.id),
                    expense: e,
                    onDelete: () =>
                        provider.deleteExpenseById(e.id),
                    onEdit: () => _edit(context, e, provider),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _edit(
      BuildContext context, Expense e, ExpenseProvider p) {
    final c =
        TextEditingController(text: e.amount.toString());
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit"),
        content: TextField(
          controller: c,
          keyboardType: TextInputType.number,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              final v = int.tryParse(c.text);
              if (v != null) {
                p.updateExpense(e, v);
                Navigator.pop(context);
              }
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }
}