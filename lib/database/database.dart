import 'package:demoproject1/model/chat_modal.dart';
import 'package:flutter/cupertino.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._instance();
  static Database? _database;

  DatabaseHelper._instance();

  final String chatDatabaseTable = 'message';
  final String chatDatabase = 'chatDB.db';

  Future<Database> get db async {
    _database ??= await initDb();
    return _database!;
  }

  Future<Database> initDb() async {
    String databasesPath = await getDatabasesPath();
    String path = join(databasesPath, chatDatabase);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $chatDatabaseTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        text TEXT,
        messageType TEXT,
        timestamp TEXT,
        isSent INTEGER,
        imagePath TEXT,
      )
    ''');
  }

  Future<void> insertData(ChatMessage msg) async {
    try {
      final d = await db;
      final res = await d.insert(chatDatabaseTable, msg.toMap());
      debugPrint('----------------res-------${res}');
    } catch (e) {
      debugPrint('----------------insertData error-------${e.toString()}');
      rethrow;
    }
  }

  Future<List<ChatMessage>> fetchData() async {
    try {
      final d = await db;
      final result = await d.query(chatDatabaseTable, orderBy: 'id ASC');
      List<ChatMessage> list = [];
      for (var i in result) {
        list.add(ChatMessage.fromMap(i as Map<String, dynamic>));
      }
      return list;
    } catch (e) {
      debugPrint('----------------fetchData error-------${e.toString()}');
      return [];
    }
  }

  Future<void> deleteData() async {
    try {
      final d = await db;
      await d.delete(chatDatabaseTable);
    } catch (e) {
      debugPrint('----------------e-------${e.toString()}');
    }
  }
}
