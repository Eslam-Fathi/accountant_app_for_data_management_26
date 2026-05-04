enum ClientType {
  individual,
  company,
  ngo;

  String get dbValue => name;
  String get displayLabel => switch (this) {
    individual => 'Individual',
    company => 'Company',
    ngo => 'NGO',
  };

  static ClientType fromDbValue(String value) {
    return ClientType.values.firstWhere((e) => e.name == value);
  }
}

enum ClientStatus {
  active,
  inactive,
  archived;

  String get dbValue => name;
  String get displayLabel => switch (this) {
    active => 'Active',
    inactive => 'Inactive',
    archived => 'Archived',
  };

  static ClientStatus fromDbValue(String value) {
    return ClientStatus.values.firstWhere((e) => e.name == value);
  }
}
