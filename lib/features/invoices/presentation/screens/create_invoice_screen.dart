import 'package:accountant_app_for_data_management_26/features/invoices/domain/enums/payment_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import '../../data/repositories/invoice_repository.dart';
import '../../../clients/data/repositories/client_repository.dart';

import '../../../../core/database/app_database.dart';

class CreateInvoiceScreen extends ConsumerStatefulWidget {
  const CreateInvoiceScreen({super.key});

  @override
  ConsumerState<CreateInvoiceScreen> createState() =>
      _CreateInvoiceScreenState();
}

class _CreateInvoiceScreenState extends ConsumerState<CreateInvoiceScreen> {
  final _formKey = GlobalKey<FormState>();
  Client? _selectedClient;
  final List<_InvoiceItemForm> _items = [
    _InvoiceItemForm(
      description: 'Professional Services',
      quantity: 1,
      unitPrice: 0,
      vatRate: 0,
    ),
  ];
  String _currency = 'USD';

  double get _subtotal =>
      _items.fold(0, (sum, item) => sum + (item.quantity * item.unitPrice));
  double get _totalVat => _items.fold(
    0,
    (sum, item) => sum + (item.quantity * item.unitPrice * item.vatRate / 100),
  );
  double get _total => _subtotal + _totalVat;

  Future<void> _save() async {
    if (_formKey.currentState!.validate() && _selectedClient != null) {
      final now = DateTime.now();
      final invoiceNumber =
          'INV-${now.year}-${now.millisecondsSinceEpoch.toString().substring(7)}';

      final header = InvoicesCompanion(
        invoiceNumber: drift.Value(invoiceNumber),
        clientId: drift.Value(_selectedClient!.id),
        issueDate: drift.Value(now),
        dueDate: drift.Value(now.add(const Duration(days: 30))),
        currency: drift.Value(_currency),
        subtotal: drift.Value(_subtotal),
        totalVat: drift.Value(_totalVat),
        total: drift.Value(_total),
        paymentStatus: drift.Value(PaymentStatus.unpaid.dbValue),
      );

      final items = _items
          .map(
            (i) => InvoiceItemsCompanion(
              description: drift.Value(i.description),
              quantity: drift.Value(i.quantity),
              unitPrice: drift.Value(i.unitPrice),
              vatRate: drift.Value(i.vatRate),
              lineTotal: drift.Value(
                i.quantity * i.unitPrice * (1 + i.vatRate / 100),
              ),
            ),
          )
          .toList();

      await ref.read(invoiceRepositoryProvider).createInvoice(header, items);
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final clientsAsync = ref.watch(
      clientsStreamProvider((query: null, status: null)),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Create Invoice')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            clientsAsync.when(
              data: (clients) => DropdownButtonFormField<Client>(
                value: _selectedClient,
                decoration: const InputDecoration(labelText: 'Client'),
                items: clients
                    .map(
                      (c) =>
                          DropdownMenuItem(value: c, child: Text(c.fullName)),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _selectedClient = v),
                validator: (v) => v == null ? 'Required' : null,
              ),
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text('Error loading clients: $e'),
            ),
            const SizedBox(height: 24),
            const Text(
              'Line Items',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ..._items.asMap().entries.map(
              (entry) => _buildItemRow(entry.key, entry.value),
            ),
            TextButton.icon(
              onPressed: () => setState(
                () => _items.add(
                  _InvoiceItemForm(
                    description: '',
                    quantity: 1,
                    unitPrice: 0,
                    vatRate: 0,
                  ),
                ),
              ),
              icon: const Icon(Icons.add),
              label: const Text('Add Item'),
            ),
            const Divider(height: 48),
            _SummaryRow(
              label: 'Subtotal',
              value: _subtotal,
              currency: _currency,
            ),
            _SummaryRow(
              label: 'VAT Total',
              value: _totalVat,
              currency: _currency,
            ),
            _SummaryRow(
              label: 'Grand Total',
              value: _total,
              currency: _currency,
              isBold: true,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _save,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: const Color(0xFF1E3A8A),
                foregroundColor: Colors.white,
              ),
              child: const Text('Generate Invoice'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemRow(int index, _InvoiceItemForm item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: TextFormField(
                    initialValue: item.description,
                    decoration: const InputDecoration(labelText: 'Description'),
                    onChanged: (v) => item.description = v,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: () => setState(() => _items.removeAt(index)),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    initialValue: item.quantity.toString(),
                    decoration: const InputDecoration(labelText: 'Qty'),
                    keyboardType: TextInputType.number,
                    onChanged: (v) =>
                        setState(() => item.quantity = double.tryParse(v) ?? 0),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    initialValue: item.unitPrice.toString(),
                    decoration: const InputDecoration(labelText: 'Price'),
                    keyboardType: TextInputType.number,
                    onChanged: (v) => setState(
                      () => item.unitPrice = double.tryParse(v) ?? 0,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    initialValue: item.vatRate.toString(),
                    decoration: const InputDecoration(labelText: 'VAT %'),
                    keyboardType: TextInputType.number,
                    onChanged: (v) =>
                        setState(() => item.vatRate = double.tryParse(v) ?? 0),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InvoiceItemForm {
  String description;
  double quantity;
  double unitPrice;
  double vatRate;
  _InvoiceItemForm({
    required this.description,
    required this.quantity,
    required this.unitPrice,
    required this.vatRate,
  });
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final double value;
  final String currency;
  final bool isBold;

  const _SummaryRow({
    required this.label,
    required this.value,
    required this.currency,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 18 : 14,
            ),
          ),
          Text(
            '${value.toStringAsFixed(2)} $currency',
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 18 : 14,
            ),
          ),
        ],
      ),
    );
  }
}
