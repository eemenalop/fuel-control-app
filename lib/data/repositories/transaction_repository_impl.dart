import 'package:fuel_control_app/data/datasources/local/database_helper.dart';
import 'package:fuel_control_app/data/models/transaction_model.dart';
import 'package:fuel_control_app/domain/entities/transaction.dart';
import 'package:fuel_control_app/domain/entities/transaction_type.dart';
import 'package:fuel_control_app/domain/repositories/transaction_repository.dart';
import 'package:sqflite/sqflite.dart' hide Transaction;

class TransactionRepositoryImpl implements TransactionRepository {
  final DatabaseHelper databaseHelper;

  TransactionRepositoryImpl(this.databaseHelper);

  @override
  Future<String> createTransaction(Transaction transaction) async {
    final db = await databaseHelper.database;
    
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final transactionModel = TransactionModel(
      id: id,
      cardId: transaction.cardId,
      type: transaction.type,
      amount: transaction.amount,
      gallons: transaction.gallons,
      fuelType: transaction.fuelType,
      gasStationName: transaction.gasStationName,
      notes: transaction.notes,
      dateTime: transaction.dateTime,
    );
    
    await db.insert(
      'transactions',
      transactionModel.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    
    return id;
  }

  @override
  Future<void> updateTransaction(Transaction transaction) async {
    final db = await databaseHelper.database;
    
    final transactionModel = transaction is TransactionModel 
        ? transaction 
        : TransactionModel.fromEntity(transaction);
    
    await db.update(
      'transactions',
      transactionModel.toMap(),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
  }

  @override
  Future<void> deleteTransaction(String id) async {
    final db = await databaseHelper.database;
    
    await db.delete(
      'transactions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<Transaction?> getTransactionById(String id) async {
    final db = await databaseHelper.database;
    
    final maps = await db.query(
      'transactions',
      where: 'id = ?',
      whereArgs: [id],
    );
    
    if (maps.isEmpty) return null;
    
    return TransactionModel.fromMap(maps.first);
  }

  @override
  Future<List<Transaction>> getTransactionsByCard(String cardId) async {
    final db = await databaseHelper.database;
    
    final maps = await db.query(
      'transactions',
      where: 'card_id = ?',
      whereArgs: [cardId],
      orderBy: 'date_time DESC',
    );
    
    return maps.map((map) => TransactionModel.fromMap(map)).toList();
  }

  @override
  Future<List<Transaction>> getTransactionsByType(
    String cardId,
    TransactionType type,
  ) async {
    final db = await databaseHelper.database;
    
    final maps = await db.query(
      'transactions',
      where: 'card_id = ? AND type = ?',
      whereArgs: [cardId, type.name],
      orderBy: 'date_time DESC',
    );
    
    return maps.map((map) => TransactionModel.fromMap(map)).toList();
  }

  @override
  Future<List<Transaction>> getTransactionsByDateRange(
    String cardId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    final db = await databaseHelper.database;
    
    final maps = await db.query(
      'transactions',
      where: 'card_id = ? AND date_time BETWEEN ? AND ?',
      whereArgs: [
        cardId,
        startDate.millisecondsSinceEpoch,
        endDate.millisecondsSinceEpoch,
      ],
      orderBy: 'date_time DESC',
    );
    
    return maps.map((map) => TransactionModel.fromMap(map)).toList();
  }

  @override
  Future<double> getTotalExpensesByCard(String cardId) async {
    final db = await databaseHelper.database;
    
    final result = await db.rawQuery(
      'SELECT SUM(amount) as total FROM transactions WHERE card_id = ? AND type = ?',
      [cardId, TransactionType.expense.name],
    );
    
    return (result.first['total'] as double?) ?? 0.0;
  }

  @override
  Future<double> getTotalRefillsByCard(String cardId) async {
    final db = await databaseHelper.database;
    
    final result = await db.rawQuery(
      'SELECT SUM(amount) as total FROM transactions WHERE card_id = ? AND type = ?',
      [cardId, TransactionType.refill.name],
    );
    
    return (result.first['total'] as double?) ?? 0.0;
  }
}
