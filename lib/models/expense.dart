class Expense {
  final String title;
  final int amount;
  final String category;
  final DateTime date;

  const Expense({
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  });
}

final List<Expense> sampleExpenses = [
  Expense(
    title: 'Lunch',
    amount: 8000,
    category: 'Food',
    date: DateTime(2026, 10, 12),
  ),
  Expense(
    title: 'Bus ticket',
    amount: 1500,
    category: 'Transport',
    date: DateTime(2026, 10, 12),
  ),
  Expense(
    title: 'Internet bill',
    amount: 35000,
    category: 'Bills',
    date: DateTime(2026, 10, 10),
  ),
  Expense(
    title: 'Cinema',
    amount: 12000,
    category: 'Fun',
    date: DateTime(2026, 10, 9),
  ),
  Expense(
    title: 'Groceries',
    amount: 27500,
    category: 'Food',
    date: DateTime(2026, 10, 8),
  ),
  Expense(
    title: 'Taxi',
    amount: 6000,
    category: 'Transport',
    date: DateTime(2026, 10, 7),
  ),
  Expense(
    title: 'Phone credit',
    amount: 10000,
    category: 'Bills',
    date: DateTime(2026, 10, 5),
  ),
  Expense(
    title: 'Football match',
    amount: 5000,
    category: 'Fun',
    date: DateTime(2026, 10, 4),
  ),
];

int totalOf(List<Expense> expenses) {
  var sum = 0;
  for (final e in expenses) {
    sum += e.amount;
  }
  return sum;
}

String formatIqd(int amount) {
  final s = amount.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
    buf.write(s[i]);
  }
  return 'IQD $buf';
}

// DateTime(2026, 10, 12) -> '12/10/2026'
String formatDate(DateTime d) => '${d.day}/${d.month}/${d.year}';
