import 'package:accountant_app_for_data_management_26/features/invoices/domain/enums/payment_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/invoice_repository.dart';

import 'create_invoice_screen.dart';
import 'invoice_detail_screen.dart';

class InvoicesListScreen extends ConsumerStatefulWidget {
  const InvoicesListScreen({super.key});

  @override
  ConsumerState<InvoicesListScreen> createState() => _InvoicesListScreenState();
}

class _InvoicesListScreenState extends ConsumerState<InvoicesListScreen> {
  PaymentStatus? _filterStatus;

  @override
  Widget build(BuildContext context) {
    final invoicesAsync = ref.watch(
      invoicesStreamProvider((clientId: null, status: _filterStatus)),
    );

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                const Text(
                  'Status Filter:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 16),
                DropdownButton<PaymentStatus?>(
                  value: _filterStatus,
                  onChanged: (value) => setState(() => _filterStatus = value),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('All')),
                    ...PaymentStatus.values.map(
                      (s) => DropdownMenuItem(
                        value: s,
                        child: Text(s.displayLabel),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: invoicesAsync.when(
              data: (invoices) => invoices.isEmpty
                  ? const Center(child: Text('No invoices found'))
                  : ListView.builder(
                      itemCount: invoices.length,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemBuilder: (context, index) {
                        final invoice = invoices[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: _StatusBadge(
                              status: PaymentStatus.fromDbValue(
                                invoice.paymentStatus,
                              ),
                            ),
                            title: Text(
                              invoice.invoiceNumber,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              'Date: ${invoice.issueDate.toString().split(' ')[0]}',
                            ),
                            trailing: Text(
                              '${invoice.total.toStringAsFixed(2)} ${invoice.currency}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E3A8A),
                              ),
                            ),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    InvoiceDetailScreen(invoice: invoice),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CreateInvoiceScreen()),
        ),
        label: const Text('New Invoice'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final PaymentStatus status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      PaymentStatus.paid => Colors.green,
      PaymentStatus.partial => Colors.orange,
      PaymentStatus.unpaid => Colors.red,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color),
      ),
      child: Text(
        status.displayLabel,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
