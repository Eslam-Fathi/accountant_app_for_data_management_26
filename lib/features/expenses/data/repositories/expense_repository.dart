import 'package:accountant_app_for_data_management_26/features/expenses/domain/enums/expense_category.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/app_database.dart';
import '../../../../shared/providers/database_provider.dart';

abstract class ExpenseRepository {
  Stream<List<Expense>> watchExpenses({
    ExpenseCategory? category,
    DateTime? start,
    DateTime? end,
  });
  Future<int> createExpense(ExpensesCompanion data);
  Future<void> updateExpense(ExpensesCompanion data);
  Future<void> deleteExpense(int id);
}

class ExpenseRepositoryImpl implements ExpenseRepository {
  final AppDatabase _db;

  ExpenseRepositoryImpl(this._db);

  @override
  Stream<List<Expense>> watchExpenses({
    ExpenseCategory? category,
    DateTime? start,
    DateTime? end,
  }) {
    return _db.expensesDao.watchAllExpenses(
      category: category?.dbValue,
      start: start,
      end: end,
    );
  }

  @override
  Future<int> createExpense(ExpensesCompanion data) {
    return _db.expensesDao.insertExpense(data);
  }

  @override
  Future<void> updateExpense(ExpensesCompanion data) async {
    await _db.expensesDao.updateExpense(data);
  }

  @override
  Future<void> deleteExpense(int id) async {
    await _db.expensesDao.deleteExpense(id);
  }
}

final expenseRepositoryProvider = Provider<ExpenseRepository>((ref) {
  return ExpenseRepositoryImpl(ref.watch(databaseProvider));
});

final expensesStreamProvider =
    StreamProvider.family<
      List<Expense>,
      ({ExpenseCategory? category, DateTime? start, DateTime? end})
    >((ref, arg) {
      return ref
          .watch(expenseRepositoryProvider)
          .watchExpenses(
            category: arg.category,
            start: arg.start,
            end: arg.end,
          );
    });
