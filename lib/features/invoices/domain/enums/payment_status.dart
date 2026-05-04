enum PaymentStatus {
  unpaid,
  partial,
  paid;

  String get dbValue => name;
  String get displayLabel => switch (this) {
    unpaid => 'Unpaid',
    partial => 'Partial',
    paid => 'Paid',
  };

  static PaymentStatus fromDbValue(String value) {
    return PaymentStatus.values.firstWhere((e) => e.name == value);
  }
}
