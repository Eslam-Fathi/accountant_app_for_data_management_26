import '../../../../core/database/app_database.dart';

class TaxCalculationService {
  double calculateTax(double taxableIncome, List<TaxBracket> brackets) {
    if (brackets.isEmpty) return 0;
    
    // Sort brackets by threshold
    final sorted = List<TaxBracket>.from(brackets)..sort((a, b) => a.threshold.compareTo(b.threshold));
    
    double totalTax = 0;
    double previousThreshold = 0;

    for (var bracket in sorted) {
      if (taxableIncome <= bracket.threshold) {
        totalTax += (taxableIncome - previousThreshold) * (bracket.rate / 100);
        return totalTax;
      } else {
        totalTax += (bracket.threshold - previousThreshold) * (bracket.rate / 100);
        previousThreshold = bracket.threshold;
      }
    }

    // Handle remaining income above the last threshold (if any)
    // In many systems, the last bracket threshold is effectively infinity or we need a final rate.
    // Assuming the last bracket's rate applies to everything above.
    if (taxableIncome > previousThreshold) {
      totalTax += (taxableIncome - previousThreshold) * (sorted.last.rate / 100);
    }

    return totalTax;
  }
}
