import 'package:fuel_control_app/domain/entities/card.dart';
import 'package:fuel_control_app/domain/entities/fuel_type.dart';
import 'package:fuel_control_app/domain/entities/transaction.dart';
import 'package:fuel_control_app/domain/entities/transaction_type.dart';
import 'package:fuel_control_app/domain/repositories/card_repository.dart';
import 'package:fuel_control_app/domain/repositories/transaction_repository.dart';

class UpdateTransaction {
  final TransactionRepository transactionRepository;
  final CardRepository cardRepository;

  UpdateTransaction(this.transactionRepository, this.cardRepository);

  Future<void> call({
    required Transaction oldTransaction,
    required double amount,
    double? gallons,
    FuelType? fuelType,
    String? gasStationName,
    String? notes,
    DateTime? dateTime,
  }) async {
    if (amount <= 0) {
      throw Exception('Amount must be greater than 0');
    }

    if (oldTransaction.type == TransactionType.expense && (gallons == null || gallons <= 0)) {
      throw Exception('Gallons must be greater than 0 for expenses');
    }

    final card = await cardRepository.getCardById(oldTransaction.cardId);
    if (card == null) {
      throw Exception('Card not found');
    }

    // Revert old transaction balance change
    double newBalance = card.currentBalance;
    if (oldTransaction.type == TransactionType.expense) {
      newBalance += oldTransaction.amount;
    } else {
      newBalance -= oldTransaction.amount;
    }

    // Apply new transaction balance change
    if (oldTransaction.type == TransactionType.expense) {
      newBalance -= amount;
    } else {
      newBalance += amount;
    }

    if (newBalance < 0) {
      throw Exception('Insufficient balance');
    }

    final updatedTransaction = oldTransaction.copyWith(
      amount: amount,
      gallons: gallons,
      fuelType: fuelType,
      gasStationName: gasStationName,
      notes: notes,
      dateTime: dateTime ?? oldTransaction.dateTime,
    );

    await transactionRepository.updateTransaction(updatedTransaction);

    final updatedCard = card.copyWith(currentBalance: newBalance);
    await cardRepository.updateCard(updatedCard);
  }
}
