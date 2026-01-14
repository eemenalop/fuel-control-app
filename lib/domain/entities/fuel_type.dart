enum FuelType {
  regular,
  premium,
  diesel;

  String get displayName {
    switch (this) {
      case FuelType.regular:
        return 'Regular';
      case FuelType.premium:
        return 'Premium';
      case FuelType.diesel:
        return 'Diesel';
    }
  }
}
