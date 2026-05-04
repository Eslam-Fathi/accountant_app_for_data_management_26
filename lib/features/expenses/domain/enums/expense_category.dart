enum ExpenseCategory {
  officeRent,
  utilities,
  salaries,
  marketing,
  travel,
  supplies,
  softwareSubscriptions,
  taxes,
  miscellaneous;

  String get dbValue => name;
  String get displayLabel => switch (this) {
    officeRent => 'Office Rent',
    utilities => 'Utilities',
    salaries => 'Salaries',
    marketing => 'Marketing',
    travel => 'Travel',
    supplies => 'Supplies',
    softwareSubscriptions => 'Software Subscriptions',
    taxes => 'Taxes',
    miscellaneous => 'Miscellaneous',
  };

  static ExpenseCategory fromDbValue(String value) {
    return ExpenseCategory.values.firstWhere((e) => e.name == value);
  }
}
