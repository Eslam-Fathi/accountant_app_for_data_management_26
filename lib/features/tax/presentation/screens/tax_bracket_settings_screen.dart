import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import '../../data/repositories/tax_repository.dart';
import '../../../../core/database/app_database.dart';

class TaxBracketSettingsScreen extends ConsumerStatefulWidget {
  const TaxBracketSettingsScreen({super.key});

  @override
  ConsumerState<TaxBracketSettingsScreen> createState() => _TaxBracketSettingsScreenState();
}

class _TaxBracketSettingsScreenState extends ConsumerState<TaxBracketSettingsScreen> {
  final List<_BracketForm> _brackets = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadBrackets();
  }

  Future<void> _loadBrackets() async {
    final existing = await ref.read(taxRepositoryProvider).getTaxBrackets();
    setState(() {
      _brackets.addAll(existing.map((e) => _BracketForm(threshold: e.threshold, rate: e.rate)));
      if (_brackets.isEmpty) {
        _brackets.add(_BracketForm(threshold: 10000, rate: 10));
      }
      _loading = false;
    });
  }

  Future<void> _save() async {
    final companions = _brackets.map((b) => TaxBracketsCompanion(
      threshold: drift.Value(b.threshold),
      rate: drift.Value(b.rate),
    )).toList();

    await ref.read(taxRepositoryProvider).saveTaxBrackets(companions);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Tax brackets saved')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
      appBar: AppBar(title: const Text('Tax Brackets')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Configure progressive tax brackets (Threshold vs Rate %)'),
          const SizedBox(height: 16),
          ..._brackets.asMap().entries.map((entry) => _buildBracketRow(entry.key, entry.value)),
          TextButton.icon(
            onPressed: () => setState(() => _brackets.add(_BracketForm(threshold: 0, rate: 0))),
            icon: const Icon(Icons.add),
            label: const Text('Add Bracket'),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: _save,
            style: ElevatedButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              backgroundColor: const Color(0xFF1E3A8A),
              foregroundColor: Colors.white,
            ),
            child: const Text('Save Configuration'),
          ),
        ],
      ),
    );
  }

  Widget _buildBracketRow(int index, _BracketForm bracket) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Expanded(
              child: TextFormField(
                initialValue: bracket.threshold.toString(),
                decoration: const InputDecoration(labelText: 'Threshold'),
                keyboardType: TextInputType.number,
                onChanged: (v) => bracket.threshold = double.tryParse(v) ?? 0,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextFormField(
                initialValue: bracket.rate.toString(),
                decoration: const InputDecoration(labelText: 'Rate %'),
                keyboardType: TextInputType.number,
                onChanged: (v) => bracket.rate = double.tryParse(v) ?? 0,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: () => setState(() => _brackets.removeAt(index)),
            ),
          ],
        ),
      ),
    );
  }
}

class _BracketForm {
  double threshold;
  double rate;
  _BracketForm({required this.threshold, required this.rate});
}
