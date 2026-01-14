import 'package:fuel_control_app/domain/entities/transaction.dart';
import 'package:fuel_control_app/domain/entities/transaction_type.dart';

abstract class TransactionRepository {
  Future<String> createTransaction(Transaction transaction);
  Future<void> updateTransaction(Transaction transaction);
  Future<void> deleteTransaction(String id);
  Future<Transaction?> getTransactionById(String id);
  Future<List<Transaction>> getTransactionsByCard(String cardId);
  Future<List<Transaction>> getTransactionsByType(
    String cardId,
    TransactionType type,
  );
  Future<List<Transaction>> getTransactionsByDateRange(
    String cardId,
    DateTime startDate,
    DateTime endDate,
  );
  Future<double> getTotalExpensesByCard(String cardId);
  Future<double> getTotalRefillsByCard(String cardId);
}
