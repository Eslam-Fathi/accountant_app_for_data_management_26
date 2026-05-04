import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../tables/expenses_table.dart';

part 'expenses_dao.g.dart';

@DriftAccessor(tables: [Expenses])
class ExpensesDao extends DatabaseAccessor<AppDatabase>
    with _$ExpensesDaoMixin {
  ExpensesDao(super.db);

  Stream<List<Expense>> watchAllExpenses({
    String? category,
    DateTime? start,
    DateTime? end,
  }) {
    final q = select(expenses);
    if (category != null) {
      q.where((t) => t.category.equals(category));
    }
    if (start != null) {
      q.where((t) => t.expenseDate.isBiggerOrEqual(Variable(start)));
    }
    if (end != null) {
      q.where((t) => t.expenseDate.isSmallerOrEqual(Variable(end)));
    }
    q.orderBy([(t) => OrderingTerm.desc(t.expenseDate)]);
    return q.watch();
  }

  Future<int> insertExpense(ExpensesCompanion data) =>
      into(expenses).insert(data);
  Future<bool> updateExpense(ExpensesCompanion data) =>
      update(expenses).replace(data);
  Future<int> deleteExpense(int id) =>
      (delete(expenses)..where((t) => t.id.equals(id))).go();
}
