class Budget {
  const Budget({
    this.id,
    required this.categoryId,
    required this.month,
    required this.limit,
  });

  final int? id;
  final int categoryId;
  final String month;
  final double limit;

  factory Budget.fromMap(Map<String, Object?> map) => Budget(
        id: map['id'] as int,
        categoryId: map['category_id'] as int,
        month: map['month'] as String,
        limit: (map['amount_limit'] as num).toDouble(),
      );

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'category_id': categoryId,
        'month': month,
        'amount_limit': limit,
      };
}
