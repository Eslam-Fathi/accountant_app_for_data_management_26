import 'dart:io';
import 'package:accountant_app_for_data_management_26/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../features/clients/presentation/screens/clients_list_screen.dart';
import '../../features/invoices/presentation/screens/invoices_list_screen.dart';
import '../../features/expenses/presentation/screens/expenses_list_screen.dart';
import '../../features/tax/presentation/screens/tax_records_screen.dart';
import '../../features/reports/presentation/screens/reports_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';

class AppScaffold extends StatefulWidget {
  final List<Widget>? actions;

  const AppScaffold({super.key, this.actions});

  @override
  State<AppScaffold> createState() => _AppScaffoldState();
}

class _AppScaffoldState extends State<AppScaffold> {
  int _selectedIndex = 0;

  List<_NavDestination> _getDestinations(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return [
      _NavDestination(icon: Icons.dashboard_outlined, label: l10n.dashboard),
      _NavDestination(icon: Icons.people_outline, label: l10n.clients),
      _NavDestination(icon: Icons.receipt_long_outlined, label: l10n.invoices),
      _NavDestination(
        icon: Icons.account_balance_wallet_outlined,
        label: l10n.expenses,
      ),
      _NavDestination(
        icon: Icons.analytics_outlined,
        label: 'Tax',
      ), // TODO: add to arb
      _NavDestination(
        icon: Icons.bar_chart_outlined,
        label: 'Reports',
      ), // TODO: add to arb
      _NavDestination(icon: Icons.settings_outlined, label: l10n.settings),
    ];
  }

  Widget _getBody(int index) {
    return switch (index) {
      0 => const ReportsScreen(),
      1 => const ClientsListScreen(),
      2 => const InvoicesListScreen(),
      3 => const ExpensesListScreen(),
      4 => const TaxRecordsScreen(),
      5 => const ReportsScreen(),
      6 => const SettingsScreen(),
      _ => const Center(child: Text('Coming Soon')),
    };
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop =
        Platform.isWindows || Platform.isMacOS || Platform.isLinux;
    final destinations = _getDestinations(context);

    if (isDesktop) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              extended: MediaQuery.of(context).size.width > 1200,
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) =>
                  setState(() => _selectedIndex = index),
              leading: const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Icon(
                  Icons.account_balance,
                  size: 32,
                  color: Color(0xFF1E3A8A),
                ),
              ),
              destinations: destinations
                  .map(
                    (d) => NavigationRailDestination(
                      icon: Icon(d.icon),
                      label: Text(d.label),
                    ),
                  )
                  .toList(),
            ),
            const VerticalDivider(thickness: 1, width: 1),
            Expanded(
              child: Scaffold(
                appBar: AppBar(
                  title: Text(destinations[_selectedIndex].label),
                  actions: widget.actions,
                ),
                body: _getBody(_selectedIndex),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(destinations[_selectedIndex].label),
        actions: widget.actions,
      ),
      body: _getBody(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: destinations
            .map(
              (d) =>
                  BottomNavigationBarItem(icon: Icon(d.icon), label: d.label),
            )
            .toList(),
      ),
    );
  }
}

class _NavDestination {
  final IconData icon;
  final String label;

  _NavDestination({required this.icon, required this.label});
}
