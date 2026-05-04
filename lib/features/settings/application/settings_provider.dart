import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../shared/providers/database_provider.dart';
import 'package:drift/drift.dart';

class AppSettings {
  final String defaultCurrency;
  final String invoicePrefix;
  final String companyName;
  final bool pinEnabled;
  final String languageCode;

  AppSettings({
    this.defaultCurrency = 'USD',
    this.invoicePrefix = 'INV',
    this.companyName = '',
    this.pinEnabled = false,
    this.languageCode = 'en',
  });

  AppSettings copyWith({
    String? defaultCurrency,
    String? invoicePrefix,
    String? companyName,
    bool? pinEnabled,
    String? languageCode,
  }) {
    return AppSettings(
      defaultCurrency: defaultCurrency ?? this.defaultCurrency,
      invoicePrefix: invoicePrefix ?? this.invoicePrefix,
      companyName: companyName ?? this.companyName,
      pinEnabled: pinEnabled ?? this.pinEnabled,
      languageCode: languageCode ?? this.languageCode,
    );
  }
}

class SettingsNotifier extends StateNotifier<AsyncValue<AppSettings>> {
  final AppDatabase _db;

  SettingsNotifier(this._db) : super(const AsyncValue.loading()) {
    loadSettings();
  }

  Future<void> loadSettings() async {
    try {
      final allSettings = await _db.select(_db.settings).get();
      final map = {for (var s in allSettings) s.key: s.value};

      state = AsyncValue.data(
        AppSettings(
          defaultCurrency: map['default_currency'] ?? 'USD',
          invoicePrefix: map['invoice_prefix'] ?? 'INV',
          companyName: map['company_name'] ?? '',
          pinEnabled: map['pin_enabled'] == 'true',
          languageCode: map['language_code'] ?? 'en',
        ),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> updateSetting(String key, String value) async {
    await _db
        .into(_db.settings)
        .insertOnConflictUpdate(
          SettingsCompanion(key: Value(key), value: Value(value)),
        );
    await loadSettings();
  }
}

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, AsyncValue<AppSettings>>((ref) {
      return SettingsNotifier(ref.watch(databaseProvider));
    });
