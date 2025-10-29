import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/glacier.dart';

class GlacierDatabase {
  static const _dbName = 'glaciers.db';
  static const _tableName = 'glaciers';
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);
    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE $_tableName(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            location TEXT,
            height REAL,
            volume REAL,
            description TEXT
          )
        ''');
      },
    );
    return _database!;
  }

  Future<int> insertGlacier(Glacier glacier) async {
    final db = await database;
    return await db.insert(_tableName, glacier.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Glacier>> getGlaciers() async {
    final db = await database;
    final maps = await db.query(_tableName);
    return maps.map((e) => Glacier.fromMap(e)).toList();
  }

  Future<int> updateGlacier(Glacier glacier) async {
    final db = await database;
    return await db.update(
      _tableName,
      glacier.toMap(),
      where: 'id = ?',
      whereArgs: [glacier.id],
    );
  }

  Future<int> deleteGlacier(int id) async {
    final db = await database;
    return await db.delete(_tableName, where: 'id = ?', whereArgs: [id]);
  }
}