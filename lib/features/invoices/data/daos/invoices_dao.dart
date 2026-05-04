import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../tables/invoices_table.dart';

part 'invoices_dao.g.dart';

@DriftAccessor(tables: [Invoices, InvoiceItems])
class InvoicesDao extends DatabaseAccessor<AppDatabase> with _$InvoicesDaoMixin {
  InvoicesDao(super.db);

  Stream<List<Invoice>> watchAllInvoices({int? clientId, String? status}) {
    final q = select(invoices);
    if (clientId != null) {
      q.where((t) => t.clientId.equals(clientId));
    }
    if (status != null) {
      q.where((t) => t.paymentStatus.equals(status));
    }
    q.orderBy([(t) => OrderingTerm.desc(t.issueDate)]);
    return q.watch();
  }

  Future<Invoice> getInvoiceById(int id) {
    return (select(invoices)..where((t) => t.id.equals(id))).getSingle();
  }

  Future<List<InvoiceItem>> getItemsForInvoice(int invoiceId) {
    return (select(invoiceItems)..where((t) => t.invoiceId.equals(invoiceId))).get();
  }

  Future<int> insertInvoice(InvoicesCompanion data) => into(invoices).insert(data);
  
  Future<void> insertInvoiceWithItems(InvoicesCompanion header, List<InvoiceItemsCompanion> items) async {
    await transaction(() async {
      final id = await insertInvoice(header);
      for (var item in items) {
        await into(invoiceItems).insert(item.copyWith(invoiceId: Value(id)));
      }
    });
  }

  Future<void> deleteInvoice(int id) => (delete(invoices)..where((t) => t.id.equals(id))).go();
}
