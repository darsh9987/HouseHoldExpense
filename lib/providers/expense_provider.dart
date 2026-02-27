import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../data/database_service.dart';
import '../models/budget.dart';
import '../models/category.dart';
import '../models/expense.dart';

class ExpenseProvider extends ChangeNotifier {
  ExpenseProvider(this._databaseService);

  final DatabaseService _databaseService;

  List<ExpenseCategory> categories = [];
  List<Expense> expenses = [];
  List<Budget> budgets = [];

  DateTime selectedMonth = DateTime.now();
  bool loading = false;

  String get monthKey => DateFormat('yyyy-MM').format(selectedMonth);
  double get totalSpent => expenses.fold(0, (sum, expense) => sum + expense.amount);

  Map<int, double> get categoryTotals {
    final totals = <int, double>{};
    for (final expense in expenses) {
      totals[expense.categoryId] = (totals[expense.categoryId] ?? 0) + expense.amount;
    }
    return totals;
  }

  double? budgetForCategory(int categoryId) {
    final budget = budgets.where((entry) => entry.categoryId == categoryId).firstOrNull;
    return budget?.limit;
  }

  Future<void> initialize() async {
    loading = true;
    notifyListeners();

    categories = await _databaseService.getCategories();
    await refresh();

    loading = false;
    notifyListeners();
  }

  Future<void> refresh() async {
    expenses = await _databaseService.getExpenses(month: selectedMonth);
    budgets = await _databaseService.getBudgets(monthKey);
    notifyListeners();
  }

  Future<void> changeMonth(DateTime month) async {
    selectedMonth = DateTime(month.year, month.month);
    await refresh();
  }

  Future<void> addExpense(Expense expense) async {
    await _databaseService.addExpense(expense);
    await refresh();
  }

  Future<void> updateExpense(Expense expense) async {
    await _databaseService.updateExpense(expense);
    await refresh();
  }

  Future<void> deleteExpense(int id) async {
    await _databaseService.deleteExpense(id);
    await refresh();
  }

  Future<void> setBudget({required int categoryId, required double limit}) async {
    await _databaseService.upsertBudget(
      Budget(categoryId: categoryId, month: monthKey, limit: limit),
    );
    await refresh();
  }

  ExpenseCategory categoryById(int id) =>
      categories.firstWhere((category) => category.id == id, orElse: () => categories.last);
}

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
