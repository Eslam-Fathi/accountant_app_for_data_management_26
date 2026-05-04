import 'package:drift/drift.dart';

class Clients extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get fullName => text()();
  TextColumn get clientType => text()(); // individual | company | ngo
  TextColumn get personalId => text()();
  TextColumn get taxId => text()();
  TextColumn get phones => text()(); // JSON array
  TextColumn get email => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get industry => text().nullable()();
  IntColumn get fiscalYearStart => integer().withDefault(const Constant(1))();
  BoolColumn get vatRegistered => boolean().withDefault(const Constant(false))();
  TextColumn get vatNumber => text().nullable()();
  DateTimeColumn get clientSince => dateTime().nullable()();
  TextColumn get status => text().withDefault(const Constant('active'))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
