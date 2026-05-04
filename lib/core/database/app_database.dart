import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/open.dart';
import 'package:sqlcipher_flutter_libs/sqlcipher_flutter_libs.dart';

import '../../features/clients/data/tables/clients_table.dart';
import '../../features/clients/data/tables/client_documents_table.dart';
import '../../features/invoices/data/tables/invoices_table.dart';
import '../../features/expenses/data/tables/expenses_table.dart';
import '../../features/tax/data/tables/tax_records_table.dart';
import '../../features/settings/data/tables/settings_table.dart';

import '../../features/clients/data/daos/clients_dao.dart';
import '../../features/clients/data/daos/client_documents_dao.dart';
import '../../features/invoices/data/daos/invoices_dao.dart';
import '../../features/expenses/data/daos/expenses_dao.dart';
import '../../features/tax/data/daos/tax_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Clients,
    ClientDocuments,
    Invoices,
    InvoiceItems,
    Expenses,
    TaxRecords,
    TaxBrackets,
    Settings,
  ],
  daos: [ClientsDao, ClientDocumentsDao, InvoicesDao, ExpensesDao, TaxDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'accountpro.db'));

    return NativeDatabase.createInBackground(
      file,
      isolateSetup: () async {
        if (Platform.isAndroid) {
          await applyWorkaroundToOpenSqlCipherOnOldAndroidVersions();
          open.overrideFor(OperatingSystem.android, openCipherOnAndroid);
        }
      },
      setup: (rawDb) {
        // In a real app, the password should be securely stored/retrieved.
        // For now, using a placeholder.
        rawDb.execute("PRAGMA key = 'accountpro-secure-key'");
      },
    );
  });
}
