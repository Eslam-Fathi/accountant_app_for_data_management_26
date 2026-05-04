import 'package:accountant_app_for_data_management_26/features/clients/domain/enums/client_enums.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/app_database.dart';
import '../../../../shared/providers/database_provider.dart';

abstract class ClientRepository {
  Stream<List<Client>> watchClients({String? query, ClientStatus? status});
  Future<Client> getClient(int id);
  Future<int> createClient(ClientsCompanion data);
  Future<void> updateClient(ClientsCompanion data);
  Future<void> deleteClient(int id);
}

class ClientRepositoryImpl implements ClientRepository {
  final AppDatabase _db;

  ClientRepositoryImpl(this._db);

  @override
  Stream<List<Client>> watchClients({String? query, ClientStatus? status}) {
    return _db.clientsDao.watchAllClients(
      query: query,
      status: status?.dbValue,
    );
  }

  @override
  Future<Client> getClient(int id) {
    return _db.clientsDao.getClientById(id);
  }

  @override
  Future<int> createClient(ClientsCompanion data) {
    return _db.clientsDao.insertClient(data);
  }

  @override
  Future<void> updateClient(ClientsCompanion data) async {
    await _db.clientsDao.updateClient(data);
  }

  @override
  Future<void> deleteClient(int id) async {
    await _db.clientsDao.deleteClient(id);
  }
}

final clientRepositoryProvider = Provider<ClientRepository>((ref) {
  return ClientRepositoryImpl(ref.watch(databaseProvider));
});

final clientsStreamProvider =
    StreamProvider.family<
      List<Client>,
      ({String? query, ClientStatus? status})
    >((ref, arg) {
      return ref
          .watch(clientRepositoryProvider)
          .watchClients(query: arg.query, status: arg.status);
    });

final clientDetailProvider = FutureProvider.family<Client, int>((ref, id) {
  return ref.watch(clientRepositoryProvider).getClient(id);
});
