class Card {
  final String? id;
  final String name;
  final double baseAmount;
  final double currentBalance;
  final int renewalDay;
  final DateTime createdAt;
  final DateTime? lastRenewalDate;
  final bool isActive;

  Card({
    this.id,
    required this.name,
    required this.baseAmount,
    required this.currentBalance,
    required this.renewalDay,
    required this.createdAt,
    this.lastRenewalDate,
    this.isActive = true,
  });

  Card copyWith({
    String? id,
    String? name,
    double? baseAmount,
    double? currentBalance,
    int? renewalDay,
    DateTime? createdAt,
    DateTime? lastRenewalDate,
    bool? isActive,
  }) {
    return Card(
      id: id ?? this.id,
      name: name ?? this.name,
      baseAmount: baseAmount ?? this.baseAmount,
      currentBalance: currentBalance ?? this.currentBalance,
      renewalDay: renewalDay ?? this.renewalDay,
      createdAt: createdAt ?? this.createdAt,
      lastRenewalDate: lastRenewalDate ?? this.lastRenewalDate,
      isActive: isActive ?? this.isActive,
    );
  }

  double get usedAmount => baseAmount - currentBalance;
  
  double get usedPercentage => baseAmount > 0 ? (usedAmount / baseAmount) * 100 : 0;
  
  double get remainingPercentage => 100 - usedPercentage;
}
