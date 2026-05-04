import 'package:accountant_app_for_data_management_26/core/database/app_database.dart';
import 'package:accountant_app_for_data_management_26/features/tax/domain/enums/tax_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/tax_repository.dart';

import 'tax_bracket_settings_screen.dart';

class TaxRecordsScreen extends ConsumerWidget {
  const TaxRecordsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taxRecordsAsync = ref.watch(taxRecordsStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tax Management'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Tax Brackets',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const TaxBracketSettingsScreen(),
              ),
            ),
          ),
        ],
      ),
      body: taxRecordsAsync.when(
        data: (records) => records.isEmpty
            ? const Center(child: Text('No tax records found'))
            : ListView.builder(
                itemCount: records.length,
                padding: const EdgeInsets.all(16),
                itemBuilder: (context, index) {
                  final record = records[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: const Icon(Icons.gavel, color: Colors.indigo),
                      title: Text(
                        TaxType.fromDbValue(record.taxType).displayLabel,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        'Date: ${record.createdAt.toString().split(' ')[0]}',
                      ),
                      trailing: Text(
                        '${record.amount.toStringAsFixed(2)} ${record.currency}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onLongPress: () => ref
                          .read(taxRepositoryProvider)
                          .deleteTaxRecord(record.id),
                    ),
                  );
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddTaxDialog(context, ref),
        label: const Text('Add Tax Record'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  void _showAddTaxDialog(BuildContext context, WidgetRef ref) {
    // Simplified dialog for adding a record
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('New Tax Record'),
        content: const Text(
          'Manual tax recording. Tax calculations based on brackets coming in next update.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
