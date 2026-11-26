import 'package:flutter/material.dart';
import '../models/expense.dart';
import 'expense_tile.dart';

class ExpenseList extends StatelessWidget {
  final List<Expense> expenses;
  final ValueChanged<Expense> onTap;

  const ExpenseList({
    super.key,
    required this.expenses,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (expenses.isEmpty) {
      return const Center(child: Text('No expenses yet'));
    }
    return ListView(
      children: [
        for (final e in expenses)
          ExpenseTile(
            expense: e,
            onTap: () => onTap(e),
          ),
      ],
    );
  }
}
