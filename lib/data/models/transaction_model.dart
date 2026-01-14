import 'package:fuel_control_app/domain/entities/fuel_type.dart';
import 'package:fuel_control_app/domain/entities/transaction.dart';
import 'package:fuel_control_app/domain/entities/transaction_type.dart';

class TransactionModel extends Transaction {
  TransactionModel({
    super.id,
    required super.cardId,
    required super.type,
    required super.amount,
    super.gallons,
    super.fuelType,
    super.gasStationName,
    super.notes,
    required super.dateTime,
  });

  factory TransactionModel.fromEntity(Transaction transaction) {
    return TransactionModel(
      id: transaction.id,
      cardId: transaction.cardId,
      type: transaction.type,
      amount: transaction.amount,
      gallons: transaction.gallons,
      fuelType: transaction.fuelType,
      gasStationName: transaction.gasStationName,
      notes: transaction.notes,
      dateTime: transaction.dateTime,
    );
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'] as String?,
      cardId: map['card_id'] as String,
      type: TransactionType.values.firstWhere(
        (e) => e.name == map['type'] as String,
      ),
      amount: map['amount'] as double,
      gallons: map['gallons'] as double?,
      fuelType: map['fuel_type'] != null
          ? FuelType.values.firstWhere(
              (e) => e.name == map['fuel_type'] as String,
            )
          : null,
      gasStationName: map['gas_station_name'] as String?,
      notes: map['notes'] as String?,
      dateTime: DateTime.fromMillisecondsSinceEpoch(map['date_time'] as int),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'card_id': cardId,
      'type': type.name,
      'amount': amount,
      'gallons': gallons,
      'fuel_type': fuelType?.name,
      'gas_station_name': gasStationName,
      'notes': notes,
      'date_time': dateTime.millisecondsSinceEpoch,
    };
  }

  Transaction toEntity() {
    return Transaction(
      id: id,
      cardId: cardId,
      type: type,
      amount: amount,
      gallons: gallons,
      fuelType: fuelType,
      gasStationName: gasStationName,
      notes: notes,
      dateTime: dateTime,
    );
  }
}
