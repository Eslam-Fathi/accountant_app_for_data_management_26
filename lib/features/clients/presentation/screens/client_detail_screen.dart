import 'package:accountant_app_for_data_management_26/features/clients/application/document_upload_provider.dart';
import 'package:accountant_app_for_data_management_26/features/clients/domain/enums/document_category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/app_database.dart';
import '../widgets/upload_document_dialog.dart';

import 'pdf_preview_screen.dart';
import 'add_edit_client_screen.dart';

class ClientDetailScreen extends ConsumerWidget {
  final Client client;

  const ClientDetailScreen({super.key, required this.client});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docsAsync = ref.watch(clientDocumentsProvider(client.id));

    return Scaffold(
      appBar: AppBar(
        title: Text(client.fullName),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AddEditClientScreen(client: client),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildInfoSection(client),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Documents',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              IconButton.filled(
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => UploadDocumentDialog(clientId: client.id),
                ),
                icon: const Icon(Icons.upload_file),
              ),
            ],
          ),
          const SizedBox(height: 16),
          docsAsync.when(
            data: (docs) => _buildDocumentGrid(context, ref, docs),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error loading documents: $e')),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(Client client) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _InfoRow(label: 'Type', value: client.clientType),
            _InfoRow(label: 'Tax ID', value: client.taxId),
            _InfoRow(label: 'Personal ID', value: client.personalId),
            _InfoRow(label: 'Email', value: client.email ?? '-'),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentGrid(
    BuildContext context,
    WidgetRef ref,
    List<ClientDocument> docs,
  ) {
    if (docs.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 40),
          child: Text(
            'No documents uploaded yet',
            style: TextStyle(color: Colors.grey),
          ),
        ),
      );
    }

    // Group by category
    final grouped = <String, List<ClientDocument>>{};
    for (var doc in docs) {
      grouped.putIfAbsent(doc.category, () => []).add(doc);
    }

    return Column(
      children: grouped.entries.map((entry) {
        final category = DocumentCategory.fromDbValue(entry.key);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                category.displayLabel,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E3A8A),
                ),
              ),
            ),
            ...entry.value.map(
              (doc) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.picture_as_pdf, color: Colors.red),
                  title: Text(doc.displayName),
                  subtitle: Text(
                    '${(doc.fileSizeBytes / 1024).toStringAsFixed(1)} KB',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => ref
                        .read(documentUploadProvider.notifier)
                        .deleteDocument(doc),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PdfPreviewScreen(document: doc),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        );
      }).toList(),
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
