import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/app_database.dart';
import '../../../../shared/providers/database_provider.dart';

abstract class TaxRepository {
  Stream<List<TaxRecord>> watchTaxRecords();
  Future<List<TaxBracket>> getTaxBrackets();
  Future<void> saveTaxBrackets(List<TaxBracketsCompanion> brackets);
  Future<int> addTaxRecord(TaxRecordsCompanion data);
  Future<void> deleteTaxRecord(int id);
}

class TaxRepositoryImpl implements TaxRepository {
  final AppDatabase _db;

  TaxRepositoryImpl(this._db);

  @override
  Stream<List<TaxRecord>> watchTaxRecords() {
    return _db.taxDao.watchAllTaxRecords();
  }

  @override
  Future<List<TaxBracket>> getTaxBrackets() {
    return _db.taxDao.getTaxBrackets();
  }

  @override
  Future<void> saveTaxBrackets(List<TaxBracketsCompanion> brackets) async {
    await _db.taxDao.updateTaxBrackets(brackets);
  }

  @override
  Future<int> addTaxRecord(TaxRecordsCompanion data) {
    return _db.taxDao.insertTaxRecord(data);
  }

  @override
  Future<void> deleteTaxRecord(int id) async {
    await _db.taxDao.deleteTaxRecord(id);
  }
}

final taxRepositoryProvider = Provider<TaxRepository>((ref) {
  return TaxRepositoryImpl(ref.watch(databaseProvider));
});

final taxRecordsStreamProvider = StreamProvider<List<TaxRecord>>((ref) {
  return ref.watch(taxRepositoryProvider).watchTaxRecords();
});
