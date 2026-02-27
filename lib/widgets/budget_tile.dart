import 'package:flutter/material.dart';

import '../models/category.dart';

class BudgetTile extends StatefulWidget {
  const BudgetTile({
    super.key,
    required this.category,
    required this.spent,
    required this.budget,
    required this.onSaveBudget,
  });

  final ExpenseCategory category;
  final double spent;
  final double? budget;
  final ValueChanged<double> onSaveBudget;

  @override
  State<BudgetTile> createState() => _BudgetTileState();
}

class _BudgetTileState extends State<BudgetTile> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.budget?.toStringAsFixed(0) ?? '');
  }

  @override
  void didUpdateWidget(covariant BudgetTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.budget != widget.budget) {
      _controller.text = widget.budget?.toStringAsFixed(0) ?? '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ratio = (widget.budget == null || widget.budget == 0)
        ? 0.0
        : (widget.spent / widget.budget!).clamp(0.0, 1.0);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(widget.category.name, style: Theme.of(context).textTheme.titleSmall)),
                Text('Spent: ${widget.spent.toStringAsFixed(0)}'),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: ratio),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Monthly budget',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {
                    final limit = double.tryParse(_controller.text);
                    if (limit != null && limit > 0) {
                      widget.onSaveBudget(limit);
                    }
                  },
                  icon: const Icon(Icons.check_circle_outline),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
