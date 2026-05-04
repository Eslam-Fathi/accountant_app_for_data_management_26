import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../core/database/app_database.dart';

class InvoicePdfService {
  Future<Uint8List> generateInvoice({
    required Invoice invoice,
    required Client client,
    required List<InvoiceItem> items,
    required String companyName,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        companyName,
                        style: pw.TextStyle(
                          fontSize: 24,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text('Accounting & Data Management'),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        'INVOICE',
                        style: pw.TextStyle(
                          fontSize: 32,
                          color: PdfColors.blue900,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text('No: ${invoice.invoiceNumber}'),
                      pw.Text(
                        'Date: ${invoice.issueDate.toString().split(' ')[0]}',
                      ),
                    ],
                  ),
                ],
              ),
              pw.SizedBox(height: 40),
              pw.Text(
                'BILL TO:',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),
              pw.Text(client.fullName),
              pw.Text('Tax ID: ${client.taxId}'),
              pw.Text(client.address ?? ''),
              pw.SizedBox(height: 40),
              pw.TableHelper.fromTextArray(
                headerStyle: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.white,
                ),
                headerDecoration: const pw.BoxDecoration(
                  color: PdfColors.blue900,
                ),
                headers: ['Description', 'Qty', 'Unit Price', 'VAT %', 'Total'],
                data: items
                    .map(
                      (i) => [
                        i.description,
                        i.quantity.toString(),
                        i.unitPrice.toStringAsFixed(2),
                        i.vatRate.toStringAsFixed(1),
                        i.lineTotal.toStringAsFixed(2),
                      ],
                    )
                    .toList(),
              ),
              pw.SizedBox(height: 20),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.end,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        'Subtotal: ${invoice.subtotal.toStringAsFixed(2)} ${invoice.currency}',
                      ),
                      pw.Text(
                        'VAT Total: ${invoice.totalVat.toStringAsFixed(2)} ${invoice.currency}',
                      ),
                      pw.Divider(),
                      pw.Text(
                        'TOTAL: ${invoice.total.toStringAsFixed(2)} ${invoice.currency}',
                        style: pw.TextStyle(
                          fontSize: 18,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.blue900,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              pw.SizedBox(height: 60),
              pw.Text(
                'Notes:',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),
              pw.Text(invoice.notesClient ?? 'Thank you for your business!'),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }
}
