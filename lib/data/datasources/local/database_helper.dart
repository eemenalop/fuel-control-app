import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('fuel_control.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'TEXT PRIMARY KEY';
    const textType = 'TEXT NOT NULL';
    const doubleType = 'REAL NOT NULL';
    const intType = 'INTEGER NOT NULL';

    await db.execute('''
      CREATE TABLE cards (
        id $idType,
        name $textType,
        base_amount $doubleType,
        current_balance $doubleType,
        renewal_day $intType,
        created_at $intType,
        last_renewal_date INTEGER,
        is_active $intType
      )
    ''');

    await db.execute('''
      CREATE TABLE transactions (
        id $idType,
        card_id $textType,
        type $textType,
        amount $doubleType,
        gallons REAL,
        fuel_type TEXT,
        gas_station_name TEXT,
        notes TEXT,
        date_time $intType,
        FOREIGN KEY (card_id) REFERENCES cards (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE INDEX idx_transactions_card_id ON transactions(card_id)
    ''');

    await db.execute('''
      CREATE INDEX idx_transactions_date_time ON transactions(date_time)
    ''');
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}
