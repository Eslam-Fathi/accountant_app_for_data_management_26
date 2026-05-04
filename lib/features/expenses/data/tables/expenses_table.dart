import 'package:accountant_app_for_data_management_26/features/clients/data/tables/clients_table.dart';
import 'package:drift/drift.dart';

class Expenses extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get expenseDate => dateTime()();
  TextColumn get category => text()();
  TextColumn get subcategory => text().nullable()();
  TextColumn get description => text()();
  RealColumn get amount => real()();
  TextColumn get currency => text().withDefault(const Constant('USD'))();
  IntColumn get clientId => integer().nullable().references(
    Clients,
    #id,
    onDelete: KeyAction.setNull,
  )();
  BoolColumn get isBillable => boolean().withDefault(const Constant(false))();
  BoolColumn get isBilled => boolean().withDefault(const Constant(false))();
  TextColumn get receiptFilePath => text().nullable()();
  TextColumn get paymentMethod => text().withDefault(const Constant('cash'))();
  BoolColumn get isTaxDeductible =>
      boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
