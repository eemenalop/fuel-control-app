enum TransactionType {
  expense,
  refill;

  String get displayName {
    switch (this) {
      case TransactionType.expense:
        return 'Expense';
      case TransactionType.refill:
        return 'Refill';
    }
  }
}
