import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuel_control_app/data/datasources/local/database_helper.dart';
import 'package:fuel_control_app/data/repositories/card_repository_impl.dart';
import 'package:fuel_control_app/data/repositories/transaction_repository_impl.dart';
import 'package:fuel_control_app/domain/repositories/card_repository.dart';
import 'package:fuel_control_app/domain/repositories/transaction_repository.dart';
import 'package:fuel_control_app/domain/usecases/card/create_card.dart';
import 'package:fuel_control_app/domain/usecases/card/get_active_card.dart';
import 'package:fuel_control_app/domain/usecases/card/renew_card_balance.dart';
import 'package:fuel_control_app/domain/usecases/card/update_card.dart';
import 'package:fuel_control_app/domain/usecases/transaction/add_expense.dart';
import 'package:fuel_control_app/domain/usecases/transaction/add_refill.dart';
import 'package:fuel_control_app/domain/usecases/transaction/delete_transaction.dart';
import 'package:fuel_control_app/domain/usecases/transaction/get_transactions.dart';
import 'package:fuel_control_app/domain/usecases/transaction/update_transaction.dart';

// Database
final databaseHelperProvider = Provider<DatabaseHelper>((ref) {
  return DatabaseHelper.instance;
});

// Repositories
final cardRepositoryProvider = Provider<CardRepository>((ref) {
  final databaseHelper = ref.watch(databaseHelperProvider);
  return CardRepositoryImpl(databaseHelper);
});

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  final databaseHelper = ref.watch(databaseHelperProvider);
  return TransactionRepositoryImpl(databaseHelper);
});

// Card Use Cases
final getActiveCardProvider = Provider<GetActiveCard>((ref) {
  final repository = ref.watch(cardRepositoryProvider);
  return GetActiveCard(repository);
});

final createCardProvider = Provider<CreateCard>((ref) {
  final repository = ref.watch(cardRepositoryProvider);
  return CreateCard(repository);
});

final updateCardProvider = Provider<UpdateCard>((ref) {
  final repository = ref.watch(cardRepositoryProvider);
  return UpdateCard(repository);
});

final renewCardBalanceProvider = Provider<RenewCardBalance>((ref) {
  final repository = ref.watch(cardRepositoryProvider);
  return RenewCardBalance(repository);
});

// Transaction Use Cases
final addExpenseProvider = Provider<AddExpense>((ref) {
  final transactionRepository = ref.watch(transactionRepositoryProvider);
  final cardRepository = ref.watch(cardRepositoryProvider);
  return AddExpense(transactionRepository, cardRepository);
});

final addRefillProvider = Provider<AddRefill>((ref) {
  final transactionRepository = ref.watch(transactionRepositoryProvider);
  final cardRepository = ref.watch(cardRepositoryProvider);
  return AddRefill(transactionRepository, cardRepository);
});

final getTransactionsProvider = Provider<GetTransactions>((ref) {
  final repository = ref.watch(transactionRepositoryProvider);
  return GetTransactions(repository);
});

final deleteTransactionProvider = Provider<DeleteTransaction>((ref) {
  final transactionRepository = ref.watch(transactionRepositoryProvider);
  final cardRepository = ref.watch(cardRepositoryProvider);
  return DeleteTransaction(transactionRepository, cardRepository);
});

final updateTransactionProvider = Provider<UpdateTransaction>((ref) {
  final transactionRepository = ref.watch(transactionRepositoryProvider);
  final cardRepository = ref.watch(cardRepositoryProvider);
  return UpdateTransaction(transactionRepository, cardRepository);
});
