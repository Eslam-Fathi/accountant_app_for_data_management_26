import 'package:accountant_app_for_data_management_26/features/clients/data/tables/clients_table.dart';
import 'package:drift/drift.dart';

class Invoices extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get invoiceNumber => text()();
  IntColumn get clientId =>
      integer().references(Clients, #id, onDelete: KeyAction.restrict)();
  DateTimeColumn get issueDate => dateTime()();
  DateTimeColumn get dueDate => dateTime()();
  TextColumn get currency => text().withDefault(const Constant('USD'))();
  RealColumn get discountAmount => real().withDefault(const Constant(0))();
  BoolColumn get discountIsPercent =>
      boolean().withDefault(const Constant(false))();
  RealColumn get subtotal => real().withDefault(const Constant(0))();
  RealColumn get totalVat => real().withDefault(const Constant(0))();
  RealColumn get total => real().withDefault(const Constant(0))();
  TextColumn get paymentStatus =>
      text().withDefault(const Constant('unpaid'))();
  RealColumn get amountPaid => real().withDefault(const Constant(0))();
  DateTimeColumn get paymentDate => dateTime().nullable()();
  TextColumn get notesInternal => text().nullable()();
  TextColumn get notesClient => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class InvoiceItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get invoiceId =>
      integer().references(Invoices, #id, onDelete: KeyAction.cascade)();
  TextColumn get description => text()();
  RealColumn get quantity => real().withDefault(const Constant(1))();
  RealColumn get unitPrice => real()();
  RealColumn get vatRate => real().withDefault(const Constant(0))();
  RealColumn get lineTotal => real()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}
