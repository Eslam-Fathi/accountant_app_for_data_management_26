import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import '../../data/repositories/client_repository.dart';
import '../../domain/enums/client_enums.dart';
import '../../../../core/database/app_database.dart';

class AddEditClientScreen extends ConsumerStatefulWidget {
  final Client? client;

  const AddEditClientScreen({super.key, this.client});

  @override
  ConsumerState<AddEditClientScreen> createState() => _AddEditClientScreenState();
}

class _AddEditClientScreenState extends ConsumerState<AddEditClientScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _personalIdController;
  late TextEditingController _taxIdController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  ClientType _type = ClientType.individual;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.client?.fullName);
    _personalIdController = TextEditingController(text: widget.client?.personalId);
    _taxIdController = TextEditingController(text: widget.client?.taxId);
    _emailController = TextEditingController(text: widget.client?.email);
    _phoneController = TextEditingController(text: widget.client?.phones); // Simplified
    if (widget.client != null) {
      _type = ClientType.fromDbValue(widget.client!.clientType);
    }
  }

  Future<void> _save() async {
    if (_formKey.currentState!.validate()) {
      final companion = ClientsCompanion(
        fullName: drift.Value(_nameController.text),
        clientType: drift.Value(_type.dbValue),
        personalId: drift.Value(_personalIdController.text),
        taxId: drift.Value(_taxIdController.text),
        email: drift.Value(_emailController.text),
        phones: drift.Value(_phoneController.text),
        updatedAt: drift.Value(DateTime.now()),
      );

      if (widget.client == null) {
        await ref.read(clientRepositoryProvider).createClient(companion);
      } else {
        await ref.read(clientRepositoryProvider).updateClient(
          companion.copyWith(id: drift.Value(widget.client!.id)),
        );
      }

      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.client == null ? 'New Client' : 'Edit Client'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<ClientType>(
              value: _type,
              decoration: const InputDecoration(labelText: 'Client Type'),
              items: ClientType.values.map((t) => DropdownMenuItem(
                value: t,
                child: Text(t.displayLabel),
              )).toList(),
              onChanged: (v) => setState(() => _type = v!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Full Name'),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _taxIdController,
              decoration: const InputDecoration(labelText: 'Tax ID'),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _personalIdController,
              decoration: const InputDecoration(labelText: 'Personal ID / Commercial Reg'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(labelText: 'Phone'),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _save,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: const Color(0xFF1E3A8A),
                foregroundColor: Colors.white,
              ),
              child: const Text('Save Client'),
            ),
          ],
        ),
      ),
    );
  }
}
