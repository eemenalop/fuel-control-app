import 'package:fuel_control_app/domain/entities/card.dart';
import 'package:fuel_control_app/domain/entities/fuel_type.dart';
import 'package:fuel_control_app/domain/entities/transaction.dart';
import 'package:fuel_control_app/domain/entities/transaction_type.dart';
import 'package:fuel_control_app/domain/repositories/card_repository.dart';
import 'package:fuel_control_app/domain/repositories/transaction_repository.dart';

class AddExpense {
  final TransactionRepository transactionRepository;
  final CardRepository cardRepository;

  AddExpense(this.transactionRepository, this.cardRepository);

  Future<String> call({
    required String cardId,
    required double amount,
    required double gallons,
    required FuelType fuelType,
    String? gasStationName,
    String? notes,
    DateTime? dateTime,
  }) async {
    if (amount <= 0) {
      throw Exception('Amount must be greater than 0');
    }

    if (gallons <= 0) {
      throw Exception('Gallons must be greater than 0');
    }

    final card = await cardRepository.getCardById(cardId);
    if (card == null) {
      throw Exception('Card not found');
    }

    if (card.currentBalance < amount) {
      throw Exception('Insufficient balance');
    }

    final transaction = Transaction(
      cardId: cardId,
      type: TransactionType.expense,
      amount: amount,
      gallons: gallons,
      fuelType: fuelType,
      gasStationName: gasStationName,
      notes: notes,
      dateTime: dateTime ?? DateTime.now(),
    );

    final transactionId = await transactionRepository.createTransaction(transaction);

    final updatedCard = card.copyWith(
      currentBalance: card.currentBalance - amount,
    );
    await cardRepository.updateCard(updatedCard);

    return transactionId;
  }
}
