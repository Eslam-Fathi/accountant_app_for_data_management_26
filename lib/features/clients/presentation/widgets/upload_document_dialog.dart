import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/enums/document_category.dart';
import '../../application/document_upload_provider.dart';

class UploadDocumentDialog extends ConsumerStatefulWidget {
  final int clientId;

  const UploadDocumentDialog({super.key, required this.clientId});

  @override
  ConsumerState<UploadDocumentDialog> createState() => _UploadDocumentDialogState();
}

class _UploadDocumentDialogState extends ConsumerState<UploadDocumentDialog> {
  DocumentCategory _category = DocumentCategory.additionalDocs;
  final _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final uploadState = ref.watch(documentUploadProvider);

    return AlertDialog(
      title: const Text('Upload Document'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<DocumentCategory>(
            value: _category,
            decoration: const InputDecoration(labelText: 'Category'),
            items: DocumentCategory.values.map((c) => DropdownMenuItem(
              value: c,
              child: Text(c.displayLabel),
            )).toList(),
            onChanged: (v) => setState(() => _category = v!),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Display Name',
              hintText: 'e.g. ID Card 2026',
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: uploadState.isLoading
              ? null
              : () async {
                  if (_nameController.text.isEmpty) return;
                  await ref.read(documentUploadProvider.notifier).uploadDocument(
                    clientId: widget.clientId,
                    category: _category,
                    displayName: _nameController.text,
                  );
                  if (mounted) Navigator.pop(context);
                },
          child: uploadState.isLoading
              ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
              : const Text('Pick & Upload'),
        ),
      ],
    );
  }
}
