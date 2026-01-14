import 'package:fuel_control_app/data/datasources/local/database_helper.dart';
import 'package:fuel_control_app/data/models/card_model.dart';
import 'package:fuel_control_app/domain/entities/card.dart';
import 'package:fuel_control_app/domain/repositories/card_repository.dart';
import 'package:sqflite/sqflite.dart';

class CardRepositoryImpl implements CardRepository {
  final DatabaseHelper databaseHelper;

  CardRepositoryImpl(this.databaseHelper);

  @override
  Future<String> createCard(Card card) async {
    final db = await databaseHelper.database;
    
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final cardModel = CardModel(
      id: id,
      name: card.name,
      baseAmount: card.baseAmount,
      currentBalance: card.currentBalance,
      renewalDay: card.renewalDay,
      createdAt: card.createdAt,
      lastRenewalDate: card.lastRenewalDate,
      isActive: card.isActive,
    );
    
    await db.insert(
      'cards',
      cardModel.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    
    return id;
  }

  @override
  Future<void> updateCard(Card card) async {
    final db = await databaseHelper.database;
    
    final cardModel = card is CardModel 
        ? card 
        : CardModel.fromEntity(card);
    
    await db.update(
      'cards',
      cardModel.toMap(),
      where: 'id = ?',
      whereArgs: [card.id],
    );
  }

  @override
  Future<void> deleteCard(String id) async {
    final db = await databaseHelper.database;
    
    await db.delete(
      'cards',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<Card?> getCardById(String id) async {
    final db = await databaseHelper.database;
    
    final maps = await db.query(
      'cards',
      where: 'id = ?',
      whereArgs: [id],
    );
    
    if (maps.isEmpty) return null;
    
    return CardModel.fromMap(maps.first);
  }

  @override
  Future<Card?> getActiveCard() async {
    final db = await databaseHelper.database;
    
    final maps = await db.query(
      'cards',
      where: 'is_active = ?',
      whereArgs: [1],
      limit: 1,
    );
    
    if (maps.isEmpty) return null;
    
    return CardModel.fromMap(maps.first);
  }

  @override
  Future<List<Card>> getAllCards() async {
    final db = await databaseHelper.database;
    
    final maps = await db.query('cards', orderBy: 'created_at DESC');
    
    return maps.map((map) => CardModel.fromMap(map)).toList();
  }
}
