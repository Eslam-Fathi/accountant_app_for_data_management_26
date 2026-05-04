import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../tables/tax_records_table.dart';

part 'tax_dao.g.dart';

@DriftAccessor(tables: [TaxRecords, TaxBrackets])
class TaxDao extends DatabaseAccessor<AppDatabase> with _$TaxDaoMixin {
  TaxDao(super.db);

  Stream<List<TaxRecord>> watchAllTaxRecords() {
    return (select(taxRecords)..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();
  }

  Future<List<TaxBracket>> getTaxBrackets() {
    return select(taxBrackets).get();
  }

  Future<void> updateTaxBrackets(List<TaxBracketsCompanion> brackets) async {
    await transaction(() async {
      await delete(taxBrackets).go();
      for (var bracket in brackets) {
        await into(taxBrackets).insert(bracket);
      }
    });
  }

  Future<int> insertTaxRecord(TaxRecordsCompanion data) => into(taxRecords).insert(data);
  Future<void> deleteTaxRecord(int id) => (delete(taxRecords)..where((t) => t.id.equals(id))).go();
}
