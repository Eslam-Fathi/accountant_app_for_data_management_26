import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../tables/clients_table.dart';

part 'clients_dao.g.dart';

@DriftAccessor(tables: [Clients])
class ClientsDao extends DatabaseAccessor<AppDatabase> with _$ClientsDaoMixin {
  ClientsDao(super.db);

  Stream<List<Client>> watchAllClients({String? query, String? status}) {
    final q = select(clients);
    if (status != null) {
      q.where((t) => t.status.equals(status));
    }
    if (query != null && query.isNotEmpty) {
      q.where((t) => 
        t.fullName.contains(query) | 
        t.taxId.contains(query) | 
        t.personalId.contains(query)
      );
    }
    q.orderBy([(t) => OrderingTerm.asc(t.fullName)]);
    return q.watch();
  }

  Future<Client> getClientById(int id) {
    return (select(clients)..where((t) => t.id.equals(id))).getSingle();
  }

  Future<int> insertClient(ClientsCompanion data) => into(clients).insert(data);
  Future<bool> updateClient(ClientsCompanion data) => update(clients).replace(data);
  Future<int> deleteClient(int id) => (delete(clients)..where((t) => t.id.equals(id))).go();
}
