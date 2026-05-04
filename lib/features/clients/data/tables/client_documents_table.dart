import 'package:drift/drift.dart';
import 'clients_table.dart';

class ClientDocuments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get clientId => integer().references(Clients, #id, onDelete: KeyAction.cascade)();
  TextColumn get category => text()();
  TextColumn get displayName => text()();
  TextColumn get originalFilename => text()();
  TextColumn get filePath => text()();
  IntColumn get fileSizeBytes => integer()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get uploadedAt => dateTime().withDefault(currentDateAndTime)();
}
