enum TaxType {
  income,
  vat,
  corporate,
  payroll;

  String get dbValue => name;
  String get displayLabel => switch (this) {
    income => 'Income Tax',
    vat => 'VAT',
    corporate => 'Corporate Tax',
    payroll => 'Payroll Tax',
  };

  static TaxType fromDbValue(String value) {
    return TaxType.values.firstWhere((e) => e.name == value);
  }
}
