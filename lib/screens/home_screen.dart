import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../providers/expense_provider.dart';
import '../widgets/budget_tile.dart';
import '../widgets/expense_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ExpenseProvider>(
      builder: (context, provider, _) {
        final monthLabel = DateFormat('MMMM yyyy').format(provider.selectedMonth);

        if (provider.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        return SafeArea(
          child: RefreshIndicator(
            onRefresh: provider.refresh,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Overview · $monthLabel',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    IconButton(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: provider.selectedMonth,
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null && context.mounted) {
                          await provider.changeMonth(DateTime(picked.year, picked.month));
                        }
                      },
                      icon: const Icon(Icons.calendar_month_outlined),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const Icon(Icons.account_balance_wallet_outlined, size: 32),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Total spent'),
                            Text(
                              NumberFormat.currency(symbol: '₹').format(provider.totalSpent),
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text('Budgets', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                ...provider.categories.map(
                  (category) => BudgetTile(
                    category: category,
                    spent: provider.categoryTotals[category.id] ?? 0,
                    budget: provider.budgetForCategory(category.id),
                    onSaveBudget: (limit) => provider.setBudget(
                      categoryId: category.id,
                      limit: limit,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text('Expenses', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                if (provider.expenses.isEmpty)
                  const Card(child: Padding(padding: EdgeInsets.all(16), child: Text('No expenses for this month yet.'))),
                ...provider.expenses.map(
                  (expense) => ExpenseTile(
                    expense: expense,
                    category: provider.categoryById(expense.categoryId),
                    onDelete: () => provider.deleteExpense(expense.id!),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
