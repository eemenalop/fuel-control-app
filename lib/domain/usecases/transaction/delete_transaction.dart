import 'package:fuel_control_app/domain/entities/transaction_type.dart';
import 'package:fuel_control_app/domain/repositories/card_repository.dart';
import 'package:fuel_control_app/domain/repositories/transaction_repository.dart';

class DeleteTransaction {
  final TransactionRepository transactionRepository;
  final CardRepository cardRepository;

  DeleteTransaction(this.transactionRepository, this.cardRepository);

  Future<void> call(String transactionId) async {
    final transaction = await transactionRepository.getTransactionById(transactionId);
    if (transaction == null) {
      throw Exception('Transaction not found');
    }

    final card = await cardRepository.getCardById(transaction.cardId);
    if (card == null) {
      throw Exception('Card not found');
    }

    // Revert balance change
    double newBalance = card.currentBalance;
    if (transaction.type == TransactionType.expense) {
      newBalance += transaction.amount;
    } else {
      newBalance -= transaction.amount;
    }

    final updatedCard = card.copyWith(currentBalance: newBalance);
    await cardRepository.updateCard(updatedCard);

    await transactionRepository.deleteTransaction(transactionId);
  }
}
