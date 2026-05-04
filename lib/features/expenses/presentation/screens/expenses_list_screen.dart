import 'package:accountant_app_for_data_management_26/features/expenses/domain/enums/expense_category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../data/repositories/expense_repository.dart';

import '../../../../core/database/app_database.dart';
import 'add_edit_expense_screen.dart';

class ExpensesListScreen extends ConsumerStatefulWidget {
  const ExpensesListScreen({super.key});

  @override
  ConsumerState<ExpensesListScreen> createState() => _ExpensesListScreenState();
}

class _ExpensesListScreenState extends ConsumerState<ExpensesListScreen> {
  ExpenseCategory? _filterCategory;

  @override
  Widget build(BuildContext context) {
    final expensesAsync = ref.watch(
      expensesStreamProvider((
        category: _filterCategory,
        start: null,
        end: null,
      )),
    );

    return Scaffold(
      body: Column(
        children: [
          _buildChartSection(expensesAsync),
          _buildFilterBar(),
          Expanded(
            child: expensesAsync.when(
              data: (expenses) => expenses.isEmpty
                  ? const Center(child: Text('No expenses recorded'))
                  : ListView.builder(
                      itemCount: expenses.length,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemBuilder: (context, index) {
                        final expense = expenses[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.blue.withOpacity(0.1),
                              child: const Icon(
                                Icons.outbound,
                                color: Colors.red,
                              ),
                            ),
                            title: Text(
                              expense.description,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              '${expense.category} • ${expense.expenseDate.toString().split(' ')[0]}',
                            ),
                            trailing: Text(
                              '-${expense.amount.toStringAsFixed(2)} ${expense.currency}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    AddEditExpenseScreen(expense: expense),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddEditExpenseScreen()),
        ),
        label: const Text('Add Expense'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildFilterBar() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          const Text(
            'Category:',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 16),
          DropdownButton<ExpenseCategory?>(
            value: _filterCategory,
            onChanged: (value) => setState(() => _filterCategory = value),
            items: [
              const DropdownMenuItem(
                value: null,
                child: Text('All Categories'),
              ),
              ...ExpenseCategory.values.map(
                (c) => DropdownMenuItem(value: c, child: Text(c.displayLabel)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChartSection(AsyncValue<List<Expense>> expensesAsync) {
    return expensesAsync.maybeWhen(
      data: (expenses) {
        if (expenses.isEmpty) return const SizedBox.shrink();

        final totals = <String, double>{};
        for (var e in expenses) {
          totals[e.category] = (totals[e.category] ?? 0) + e.amount;
        }

        return Container(
          height: 200,
          padding: const EdgeInsets.all(16),
          child: PieChart(
            PieChartData(
              sections: totals.entries.map((e) {
                return PieChartSectionData(
                  value: e.value,
                  title: '',
                  radius: 50,
                  color:
                      Colors.primaries[totals.keys.toList().indexOf(e.key) %
                          Colors.primaries.length],
                );
              }).toList(),
            ),
          ),
        );
      },
      orElse: () => const SizedBox.shrink(),
    );
  }
}
