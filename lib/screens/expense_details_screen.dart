import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../widgets/expense_tile.dart';

// Shows one expense. Returns true to the previous
// screen if the user deletes it.
class ExpenseDetailsScreen extends StatelessWidget {
  final Expense expense;

  const ExpenseDetailsScreen({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(expense.title)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: CircleAvatar(
              radius: 40,
              child: Icon(iconFor(expense.category), size: 40),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            formatIqd(expense.amount),
            textAlign: TextAlign.center,
            style: text.headlineMedium,
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.category),
            title: const Text('Category'),
            subtitle: Text(expense.category),
          ),
          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: const Text('Date'),
            subtitle: Text(formatDate(expense.date)),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            icon: const Icon(Icons.delete),
            label: const Text('Delete expense'),
            onPressed: () {
              Navigator.pop(context, true); // send back "true"
            },
          ),
        ],
      ),
    );
  }
}
