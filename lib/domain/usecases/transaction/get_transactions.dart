import 'package:fuel_control_app/domain/entities/transaction.dart';
import 'package:fuel_control_app/domain/repositories/transaction_repository.dart';

class GetTransactions {
  final TransactionRepository repository;

  GetTransactions(this.repository);

  Future<List<Transaction>> call(String cardId) async {
    final transactions = await repository.getTransactionsByCard(cardId);
    transactions.sort((a, b) => b.dateTime.compareTo(a.dateTime));
    return transactions;
  }
}
