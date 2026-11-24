// This file has been moved from lib/ui/screen/bookmarks/ to lib/DB_helper/.
// No code changes needed. 

import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../ui/screen/home/home_state.dart';

class BookmarkDbHelper {
  static final BookmarkDbHelper _instance = BookmarkDbHelper._internal();
  factory BookmarkDbHelper() => _instance;
  BookmarkDbHelper._internal();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'bookmarks.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE bookmarks(
            id TEXT PRIMARY KEY,
            title TEXT,
            publishedDate TEXT,
            thumbnail TEXT,
            rawData TEXT
          )
        ''');
      },
    );
  }

  Future<void> insertBookmark(BookItem book) async {
    final dbClient = await db;
    await dbClient.insert(
      'bookmarks',
      {
        'id': book.id,
        'title': book.title,
        'publishedDate': book.publishedDate,
        'thumbnail': book.thumbnail,
        'rawData': jsonEncode(book.rawData),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteBookmark(String id) async {
    final dbClient = await db;
    await dbClient.delete('bookmarks', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<BookItem>> getBookmarks() async {
    final dbClient = await db;
    final maps = await dbClient.query('bookmarks');
    return maps.map((map) => BookItem(
      id: map['id'] as String,
      title: map['title'] as String,
      publishedDate: map['publishedDate'] as String?,
      thumbnail: map['thumbnail'] as String?,
      rawData: jsonDecode(map['rawData'] as String),
    )).toList();
  }

  Future<void> clearBookmarks() async {
    final dbClient = await db;
    await dbClient.delete('bookmarks');
  }
} 