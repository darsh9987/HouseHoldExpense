class Expense {
  const Expense({
    this.id,
    required this.amount,
    required this.categoryId,
    required this.date,
    this.note,
    this.createdAt,
  });

  final int? id;
  final double amount;
  final int categoryId;
  final DateTime date;
  final String? note;
  final DateTime? createdAt;

  Expense copyWith({
    int? id,
    double? amount,
    int? categoryId,
    DateTime? date,
    String? note,
    DateTime? createdAt,
  }) =>
      Expense(
        id: id ?? this.id,
        amount: amount ?? this.amount,
        categoryId: categoryId ?? this.categoryId,
        date: date ?? this.date,
        note: note ?? this.note,
        createdAt: createdAt ?? this.createdAt,
      );

  factory Expense.fromMap(Map<String, Object?> map) => Expense(
        id: map['id'] as int,
        amount: (map['amount'] as num).toDouble(),
        categoryId: map['category_id'] as int,
        date: DateTime.parse(map['date'] as String),
        note: map['note'] as String?,
        createdAt: map['created_at'] == null
            ? null
            : DateTime.parse(map['created_at'] as String),
      );

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'amount': amount,
        'category_id': categoryId,
        'date': date.toIso8601String(),
        'note': note,
        'created_at': (createdAt ?? DateTime.now()).toIso8601String(),
      };
}
