import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/budget.dart';
import '../models/category.dart';
import '../models/expense.dart';

class DatabaseService {
  DatabaseService._();
  static final DatabaseService instance = DatabaseService._();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final dbPath = await getDatabasesPath();
    return openDatabase(
      join(dbPath, 'household_expense.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE categories(
            id INTEGER PRIMARY KEY,
            name TEXT NOT NULL,
            color INTEGER NOT NULL,
            icon INTEGER NOT NULL,
            default_budget REAL
          )
        ''');
        await db.execute('''
          CREATE TABLE expenses(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            amount REAL NOT NULL,
            category_id INTEGER NOT NULL,
            date TEXT NOT NULL,
            note TEXT,
            created_at TEXT NOT NULL,
            FOREIGN KEY(category_id) REFERENCES categories(id)
          )
        ''');
        await db.execute('''
          CREATE TABLE budgets(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            category_id INTEGER NOT NULL,
            month TEXT NOT NULL,
            amount_limit REAL NOT NULL,
            UNIQUE(category_id, month),
            FOREIGN KEY(category_id) REFERENCES categories(id)
          )
        ''');

        await _seedCategories(db);
      },
    );
  }

  Future<void> _seedCategories(Database db) async {
    const seeds = <ExpenseCategory>[
      ExpenseCategory(id: 1, name: 'Food', color: 0xFFEF5350, icon: 0xe56c),
      ExpenseCategory(id: 2, name: 'Transport', color: 0xFF42A5F5, icon: 0xe530),
      ExpenseCategory(id: 3, name: 'Bills', color: 0xFFAB47BC, icon: 0xe0e1),
      ExpenseCategory(id: 4, name: 'Shopping', color: 0xFFFFA726, icon: 0xe59c),
      ExpenseCategory(id: 5, name: 'Health', color: 0xFF26A69A, icon: 0xe3f2),
      ExpenseCategory(id: 6, name: 'Other', color: 0xFF8D6E63, icon: 0xe88a),
    ];

    for (final category in seeds) {
      await db.insert('categories', category.toMap());
    }
  }

  Future<List<ExpenseCategory>> getCategories() async {
    final db = await database;
    final rows = await db.query('categories', orderBy: 'name ASC');
    return rows.map(ExpenseCategory.fromMap).toList();
  }

  Future<List<Expense>> getExpenses({DateTime? month}) async {
    final db = await database;
    String? where;
    List<Object?>? args;

    if (month != null) {
      final from = DateTime(month.year, month.month);
      final to = DateTime(month.year, month.month + 1);
      where = 'date >= ? AND date < ?';
      args = [from.toIso8601String(), to.toIso8601String()];
    }

    final rows = await db.query(
      'expenses',
      where: where,
      whereArgs: args,
      orderBy: 'date DESC, id DESC',
    );
    return rows.map(Expense.fromMap).toList();
  }

  Future<int> addExpense(Expense expense) async {
    final db = await database;
    return db.insert('expenses', expense.toMap());
  }

  Future<int> updateExpense(Expense expense) async {
    final db = await database;
    return db.update(
      'expenses',
      expense.toMap(),
      where: 'id = ?',
      whereArgs: [expense.id],
    );
  }

  Future<int> deleteExpense(int id) async {
    final db = await database;
    return db.delete('expenses', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Budget>> getBudgets(String month) async {
    final db = await database;
    final rows = await db.query('budgets', where: 'month = ?', whereArgs: [month]);
    return rows.map(Budget.fromMap).toList();
  }

  Future<void> upsertBudget(Budget budget) async {
    final db = await database;
    await db.insert(
      'budgets',
      budget.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}
