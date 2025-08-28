import 'dart:async';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/product.dart';

class DatabaseHelper {
  static Database? _database;
  static const String _tableName = 'products';

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'my_db.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        // When creating the db, create the table
        await db.execute('''
      CREATE TABLE $_tableName (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT NOT NULL
      )
    ''');
      },
    );
  }

  Future<void> saveProducts(List<Product> products) async {
    final db = await database;
    final batch = db.batch();

    await db.delete(_tableName);

    for (final product in products) {
      batch.insert(_tableName, {
        'id': product.id,
        'name': product.name,
        'description': product.description,
      });
    }

    await batch.commit(noResult: true);
  }

  Future<List<Product>> getProducts() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(_tableName);

    return List.generate(maps.length, (i) {
      return Product(
        id: maps[i]['id'],
        name: maps[i]['name'],
        description: maps[i]['description'],
      );
    });
  }

  Future<void> clearCache() async {
    final db = await database;
    await db.delete(_tableName);
  }

  Future<void> close() async {
    await _database?.close();
    _database = null;
  }
}
