import 'package:accountant_app_for_data_management_26/features/expenses/domain/enums/expense_category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import '../../data/repositories/expense_repository.dart';

import '../../../../core/database/app_database.dart';

class AddEditExpenseScreen extends ConsumerStatefulWidget {
  final Expense? expense;

  const AddEditExpenseScreen({super.key, this.expense});

  @override
  ConsumerState<AddEditExpenseScreen> createState() =>
      _AddEditExpenseScreenState();
}

class _AddEditExpenseScreenState extends ConsumerState<AddEditExpenseScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _descriptionController;
  late TextEditingController _amountController;
  ExpenseCategory _category = ExpenseCategory.miscellaneous;
  DateTime _date = DateTime.now();

  @override
  void initState() {
    super.initState();
    _descriptionController = TextEditingController(
      text: widget.expense?.description,
    );
    _amountController = TextEditingController(
      text: widget.expense?.amount.toString(),
    );
    if (widget.expense != null) {
      _category = ExpenseCategory.fromDbValue(widget.expense!.category);
      _date = widget.expense!.expenseDate;
    }
  }

  Future<void> _save() async {
    if (_formKey.currentState!.validate()) {
      final companion = ExpensesCompanion(
        description: drift.Value(_descriptionController.text),
        amount: drift.Value(double.parse(_amountController.text)),
        category: drift.Value(_category.dbValue),
        expenseDate: drift.Value(_date),
        currency: const drift.Value('USD'),
      );

      if (widget.expense == null) {
        await ref.read(expenseRepositoryProvider).createExpense(companion);
      } else {
        await ref
            .read(expenseRepositoryProvider)
            .updateExpense(
              companion.copyWith(id: drift.Value(widget.expense!.id)),
            );
      }

      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.expense == null ? 'Add Expense' : 'Edit Expense'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<ExpenseCategory>(
              value: _category,
              decoration: const InputDecoration(labelText: 'Category'),
              items: ExpenseCategory.values
                  .map(
                    (c) =>
                        DropdownMenuItem(value: c, child: Text(c.displayLabel)),
                  )
                  .toList(),
              onChanged: (v) => setState(() => _category = v!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Description'),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _amountController,
              decoration: const InputDecoration(labelText: 'Amount'),
              keyboardType: TextInputType.number,
              validator: (v) =>
                  double.tryParse(v!) == null ? 'Invalid amount' : null,
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('Date'),
              subtitle: Text(_date.toString().split(' ')[0]),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final d = await showDatePicker(
                  context: context,
                  initialDate: _date,
                  firstDate: DateTime(2020),
                  lastDate: DateTime.now(),
                );
                if (d != null) setState(() => _date = d);
              },
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _save,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: Colors.red[900],
                foregroundColor: Colors.white,
              ),
              child: const Text('Save Expense'),
            ),
          ],
        ),
      ),
    );
  }
}
