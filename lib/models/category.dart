class ExpenseCategory {
  const ExpenseCategory({
    required this.id,
    required this.name,
    required this.color,
    required this.icon,
    this.defaultBudget,
  });

  final int id;
  final String name;
  final int color;
  final int icon;
  final double? defaultBudget;

  factory ExpenseCategory.fromMap(Map<String, Object?> map) => ExpenseCategory(
        id: map['id'] as int,
        name: map['name'] as String,
        color: map['color'] as int,
        icon: map['icon'] as int,
        defaultBudget: (map['default_budget'] as num?)?.toDouble(),
      );

  Map<String, Object?> toMap() => {
        'id': id,
        'name': name,
        'color': color,
        'icon': icon,
        'default_budget': defaultBudget,
      };
}
