import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../tables/client_documents_table.dart';

part 'client_documents_dao.g.dart';

@DriftAccessor(tables: [ClientDocuments])
class ClientDocumentsDao extends DatabaseAccessor<AppDatabase> with _$ClientDocumentsDaoMixin {
  ClientDocumentsDao(super.db);

  Stream<List<ClientDocument>> watchDocumentsForClient(int clientId, {String? category}) {
    final q = select(clientDocuments)..where((t) => t.clientId.equals(clientId));
    if (category != null) {
      q.where((t) => t.category.equals(category));
    }
    q.orderBy([(t) => OrderingTerm.desc(t.uploadedAt)]);
    return q.watch();
  }

  Future<int> insertDocument(ClientDocumentsCompanion data) => into(clientDocuments).insert(data);
  Future<bool> updateDocument(ClientDocumentsCompanion data) => update(clientDocuments).replace(data);
  Future<int> deleteDocument(int id) => (delete(clientDocuments)..where((t) => t.id.equals(id))).go();
}
