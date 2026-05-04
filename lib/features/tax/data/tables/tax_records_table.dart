import 'package:drift/drift.dart';
import '../../../clients/data/tables/clients_table.dart';

class TaxRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get clientId => integer().references(Clients, #id, onDelete: KeyAction.cascade)();
  IntColumn get taxYear => integer()();
  TextColumn get taxType => text()(); // income | vat | corporate | custom
  RealColumn get amount => real().withDefault(const Constant(0))();
  TextColumn get currency => text().withDefault(const Constant('USD'))();
  RealColumn get grossIncome => real().withDefault(const Constant(0))();
  RealColumn get totalDeductions => real().withDefault(const Constant(0))();
  RealColumn get taxableIncome => real().withDefault(const Constant(0))();
  RealColumn get taxOwed => real().withDefault(const Constant(0))();
  RealColumn get taxPaid => real().withDefault(const Constant(0))();
  RealColumn get balanceDue => real().withDefault(const Constant(0))();
  TextColumn get filingStatus => text().withDefault(const Constant('draft'))();
  DateTimeColumn get filingDate => dateTime().nullable()();
  TextColumn get returnFilePath => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => [
    {clientId, taxYear, taxType},
  ];
}

class TaxBrackets extends Table {
  IntColumn get id => integer().autoIncrement()();
  RealColumn get threshold => real()();
  RealColumn get rate => real()();
}
