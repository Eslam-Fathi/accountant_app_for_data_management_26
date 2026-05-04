import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';
import '../../../../core/database/app_database.dart';
import '../../data/repositories/invoice_repository.dart';
import '../../../clients/data/repositories/client_repository.dart';
import '../../application/invoice_pdf_service.dart';
import '../../../settings/application/settings_provider.dart';

class InvoiceDetailScreen extends ConsumerWidget {
  final Invoice invoice;

  const InvoiceDetailScreen({super.key, required this.invoice});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clientAsync = ref.watch(clientDetailProvider(invoice.clientId));

    return Scaffold(
      appBar: AppBar(
        title: Text(invoice.invoiceNumber),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () => _previewPdf(context, ref),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              await ref.read(invoiceRepositoryProvider).deleteInvoice(invoice.id);
              if (context.mounted) Navigator.pop(context);
            },
          ),
        ],
      ),
      body: clientAsync.when(
        data: (client) => _buildContent(context, ref, client),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }

  Future<void> _previewPdf(BuildContext context, WidgetRef ref) async {
    final client = await ref.read(clientRepositoryProvider).getClient(invoice.clientId);
    final items = await ref.read(invoiceRepositoryProvider).getInvoiceItems(invoice.id);
    final settings = ref.read(settingsProvider).value;
    
    final pdfBytes = await InvoicePdfService().generateInvoice(
      invoice: invoice,
      client: client,
      items: items,
      companyName: settings?.companyName ?? 'AccountPro',
    );

    await Printing.layoutPdf(onLayout: (_) => pdfBytes);
  }

  Widget _buildContent(BuildContext context, WidgetRef ref, Client client) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _Section(title: 'Client Info', child: Column(
          children: [
            _InfoRow(label: 'Bill To', value: client.fullName),
            _InfoRow(label: 'Tax ID', value: client.taxId),
          ],
        )),
        const SizedBox(height: 16),
        _Section(title: 'Invoice Info', child: Column(
          children: [
            _InfoRow(label: 'Status', value: invoice.paymentStatus),
            _InfoRow(label: 'Issue Date', value: invoice.issueDate.toString().split(' ')[0]),
            _InfoRow(label: 'Due Date', value: invoice.dueDate.toString().split(' ')[0]),
            _InfoRow(label: 'Currency', value: invoice.currency),
          ],
        )),
        const SizedBox(height: 24),
        const Text('Items', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        FutureBuilder<List<InvoiceItem>>(
          future: ref.read(invoiceRepositoryProvider).getInvoiceItems(invoice.id),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return const LinearProgressIndicator();
            return Column(
              children: snapshot.data!.map((item) => ListTile(
                title: Text(item.description),
                subtitle: Text('${item.quantity} x ${item.unitPrice.toStringAsFixed(2)}'),
                trailing: Text('${item.lineTotal.toStringAsFixed(2)} ${invoice.currency}'),
              )).toList(),
            );
          }
        ),
        const Divider(height: 48),
        _SummaryRow(label: 'Total', value: invoice.total, currency: invoice.currency, isBold: true),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;
  const _Section({required this.title, required this.child});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E3A8A))),
        const SizedBox(height: 8),
        Card(child: Padding(padding: const EdgeInsets.all(16), child: child)),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final double value;
  final String currency;
  final bool isBold;
  const _SummaryRow({required this.label, required this.value, required this.currency, this.isBold = false});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal, fontSize: isBold ? 18 : 14)),
        Text('${value.toStringAsFixed(2)} $currency', style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal, fontSize: isBold ? 18 : 14)),
      ],
    );
  }
}
