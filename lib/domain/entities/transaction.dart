import 'package:fuel_control_app/domain/entities/fuel_type.dart';
import 'package:fuel_control_app/domain/entities/transaction_type.dart';

class Transaction {
  final String? id;
  final String cardId;
  final TransactionType type;
  final double amount;
  final double? gallons;
  final FuelType? fuelType;
  final String? gasStationName;
  final String? notes;
  final DateTime dateTime;

  Transaction({
    this.id,
    required this.cardId,
    required this.type,
    required this.amount,
    this.gallons,
    this.fuelType,
    this.gasStationName,
    this.notes,
    required this.dateTime,
  });

  double? get pricePerGallon {
    if (gallons != null && gallons! > 0) {
      return amount / gallons!;
    }
    return null;
  }

  Transaction copyWith({
    String? id,
    String? cardId,
    TransactionType? type,
    double? amount,
    double? gallons,
    FuelType? fuelType,
    String? gasStationName,
    String? notes,
    DateTime? dateTime,
  }) {
    return Transaction(
      id: id ?? this.id,
      cardId: cardId ?? this.cardId,
      type: type ?? this.type,
      amount: amount ?? this.amount,
      gallons: gallons ?? this.gallons,
      fuelType: fuelType ?? this.fuelType,
      gasStationName: gasStationName ?? this.gasStationName,
      notes: notes ?? this.notes,
      dateTime: dateTime ?? this.dateTime,
    );
  }
}
