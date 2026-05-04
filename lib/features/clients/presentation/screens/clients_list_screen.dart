import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/client_repository.dart';
import '../../domain/enums/client_enums.dart';
import '../../../../core/database/app_database.dart';
import 'add_edit_client_screen.dart';
import 'client_detail_screen.dart';

class ClientsListScreen extends ConsumerStatefulWidget {
  const ClientsListScreen({super.key});

  @override
  ConsumerState<ClientsListScreen> createState() => _ClientsListScreenState();
}

class _ClientsListScreenState extends ConsumerState<ClientsListScreen> {
  final _searchController = TextEditingController();
  ClientStatus? _filterStatus = ClientStatus.active;

  @override
  Widget build(BuildContext context) {
    final clientsAsync = ref.watch(clientsStreamProvider((
      query: _searchController.text,
      status: _filterStatus,
    )));

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search clients...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 16),
                DropdownButton<ClientStatus?>(
                  value: _filterStatus,
                  onChanged: (value) => setState(() => _filterStatus = value),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('All Status')),
                    ...ClientStatus.values.map((s) => DropdownMenuItem(
                          value: s,
                          child: Text(s.displayLabel),
                        )),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: clientsAsync.when(
              data: (clients) => clients.isEmpty
                  ? const Center(child: Text('No clients found'))
                  : ListView.builder(
                      itemCount: clients.length,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemBuilder: (context, index) {
                        final client = clients[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            title: Text(client.fullName, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text('${client.clientType} • ${client.taxId}'),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ClientDetailScreen(client: client),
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
          MaterialPageRoute(builder: (_) => const AddEditClientScreen()),
        ),
        label: const Text('Add Client'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
