import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/category.dart';
import '../models/expense.dart';

class ExpenseTile extends StatelessWidget {
  const ExpenseTile({
    super.key,
    required this.expense,
    required this.category,
    required this.onDelete,
  });

  final Expense expense;
  final ExpenseCategory category;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Color(category.color),
          child: Icon(IconData(category.icon, fontFamily: 'MaterialIcons'), color: Colors.white),
        ),
        title: Text(category.name),
        subtitle: Text(
          '${DateFormat('dd MMM').format(expense.date)} ${expense.note == null ? '' : '• ${expense.note}'}',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(NumberFormat.currency(symbol: '₹').format(expense.amount)),
            IconButton(onPressed: onDelete, icon: const Icon(Icons.delete_outline)),
          ],
        ),
      ),
    );
  }
}
