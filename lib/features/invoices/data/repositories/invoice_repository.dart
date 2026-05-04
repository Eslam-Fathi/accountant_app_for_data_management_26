import 'package:accountant_app_for_data_management_26/features/invoices/domain/enums/payment_status.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/app_database.dart';
import '../../../../shared/providers/database_provider.dart';

abstract class InvoiceRepository {
  Stream<List<Invoice>> watchInvoices({int? clientId, PaymentStatus? status});
  Future<void> createInvoice(
    InvoicesCompanion header,
    List<InvoiceItemsCompanion> items,
  );
  Future<List<InvoiceItem>> getInvoiceItems(int invoiceId);
  Future<void> deleteInvoice(int id);
}

class InvoiceRepositoryImpl implements InvoiceRepository {
  final AppDatabase _db;

  InvoiceRepositoryImpl(this._db);

  @override
  Stream<List<Invoice>> watchInvoices({int? clientId, PaymentStatus? status}) {
    return _db.invoicesDao.watchAllInvoices(
      clientId: clientId,
      status: status?.dbValue,
    );
  }

  @override
  Future<void> createInvoice(
    InvoicesCompanion header,
    List<InvoiceItemsCompanion> items,
  ) async {
    await _db.invoicesDao.insertInvoiceWithItems(header, items);
  }

  @override
  Future<List<InvoiceItem>> getInvoiceItems(int invoiceId) {
    return _db.invoicesDao.getItemsForInvoice(invoiceId);
  }

  @override
  Future<void> deleteInvoice(int id) async {
    await _db.invoicesDao.deleteInvoice(id);
  }
}

final invoiceRepositoryProvider = Provider<InvoiceRepository>((ref) {
  return InvoiceRepositoryImpl(ref.watch(databaseProvider));
});

final invoicesStreamProvider =
    StreamProvider.family<
      List<Invoice>,
      ({int? clientId, PaymentStatus? status})
    >((ref, arg) {
      return ref
          .watch(invoiceRepositoryProvider)
          .watchInvoices(clientId: arg.clientId, status: arg.status);
    });
