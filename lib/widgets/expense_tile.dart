import 'package:flutter/material.dart';
import '../models/expense.dart';

// Picks an icon for each category (Week 3).
IconData iconFor(String category) {
  switch (category) {
    case 'Food':
      return Icons.restaurant;
    case 'Transport':
      return Icons.directions_bus;
    case 'Bills':
      return Icons.receipt_long;
    case 'Fun':
      return Icons.celebration;
    default:
      return Icons.payments;
  }
}

class ExpenseTile extends StatelessWidget {
  final Expense expense;
  final VoidCallback onTap;

  const ExpenseTile({
    super.key,
    required this.expense,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        child: Icon(iconFor(expense.category)),
      ),
      title: Text(expense.title),
      subtitle: Text('${expense.category} · ${formatDate(expense.date)}'),
      trailing: Text(
        formatIqd(expense.amount),
        style: Theme.of(context).textTheme.titleMedium,
      ),
      onTap: onTap,
    );
  }
}
