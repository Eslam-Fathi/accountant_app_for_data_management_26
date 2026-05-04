import 'package:accountant_app_for_data_management_26/features/expenses/data/repositories/expense_repository.dart';
import 'package:accountant_app_for_data_management_26/features/invoices/data/repositories/invoice_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';

class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final invoicesAsync = ref.watch(
      invoicesStreamProvider((clientId: null, status: null)),
    );
    final expensesAsync = ref.watch(
      expensesStreamProvider((category: null, start: null, end: null)),
    );

    return Scaffold(
      body: invoicesAsync.when(
        data: (invoices) => expensesAsync.when(
          data: (expenses) => _buildReport(context, invoices, expenses),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Error: $e')),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }

  Widget _buildReport(
    BuildContext context,
    List<dynamic> invoices,
    List<dynamic> expenses,
  ) {
    final totalIncome = invoices.fold(
      0.0,
      (sum, i) => sum + (i.total as double),
    );
    final totalExpenses = expenses.fold(
      0.0,
      (sum, e) => sum + (e.amount as double),
    );
    final netProfit = totalIncome - totalExpenses;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Financial Summary',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        _buildStatCard('Total Income', totalIncome, Colors.green),
        _buildStatCard('Total Expenses', totalExpenses, Colors.red),
        _buildStatCard(
          'Net Profit',
          netProfit,
          netProfit >= 0 ? Colors.blue : Colors.orange,
        ),
        const SizedBox(height: 32),
        const Text(
          'Cash Flow Visualization',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 250,
          child: BarChart(
            BarChartData(
              barGroups: [
                BarChartGroupData(
                  x: 0,
                  barRods: [
                    BarChartRodData(toY: totalIncome, color: Colors.green),
                  ],
                ),
                BarChartGroupData(
                  x: 1,
                  barRods: [
                    BarChartRodData(toY: totalExpenses, color: Colors.red),
                  ],
                ),
              ],
              titlesData: FlTitlesData(
                show: true,
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (val, _) =>
                        Text(val == 0 ? 'Income' : 'Expenses'),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String label, double value, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(label),
        trailing: Text(
          '${value.toStringAsFixed(2)} USD',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }
}
