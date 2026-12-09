import 'dart:io';

import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

final movieWatchlistSql = ''' 
  CREATE TABLE IF NOT EXISTS movie_watchlist (
    id INTEGER PRIMARY KEY,
    mediaType TEXT,
    title TEXT,
    poster TEXT,
    genres TEXT,
    year INTEGER,
    rating REAL,
    description TEXT
  )
''';
final tvWatchlistSql = ''' 
  CREATE TABLE IF NOT EXISTS tv_watchlist (
    id INTEGER PRIMARY KEY,
    mediaType TEXT,
    title TEXT,
    poster TEXT,
    genres TEXT,
    year INTEGER,
    rating REAL,
    description TEXT
  )
''';
final movieWatchedSql = ''' 
  CREATE TABLE IF NOT EXISTS movie_watched (
    id INTEGER PRIMARY KEY,
    mediaType TEXT,
    title TEXT,
    poster TEXT,
    genres TEXT,
    year INTEGER,
    rating REAL,
    description TEXT,
    watched_at TEXT
  )
''';
final tvWatchedSql = ''' 
  CREATE TABLE IF NOT EXISTS tv_watched (
    id INTEGER PRIMARY KEY,
    mediaType TEXT,
    title TEXT,
    poster TEXT,
    genres TEXT,
    year INTEGER,
    rating REAL,
    description TEXT,
    watched_at TEXT
  )
''';
void initializeDatabase() {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
}

Future<Database> openDatabaseConnection({String? databasePath}) async {
  final path = databasePath ?? await getDefaultDatabasePath();

  return await databaseFactory.openDatabase(path);
}

Future<String> getDefaultDatabasePath() async {
  final directory = await getApplicationSupportDirectory();
  return join(directory.path, 'vicunahub.db');
}

Future<void> createTables(Database db) async {
  await db.execute(movieWatchlistSql);
  await db.execute(tvWatchlistSql);
  await db.execute(movieWatchedSql);
  await db.execute(tvWatchedSql);
}

Future<Database> initializeAppDatabase() async {
  initializeDatabase();

  final db = await openDatabaseConnection();

  await createTables(db);

  return db;
}
