import 'dart:io';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';

/// Database Helper for CST2335 Final Project
/// Team Members & Topics:
/// - Mahmoud Abou Salem: Customer list page
/// - Michael Muliro: Airplane List page
/// - Avin Malik: Reservation list page
/// - Nissen Sandigu: Flight list page
class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    String path = join(await getDatabasesPath(), 'flight_booking_system.db');
    return await openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          try {
            await db.execute('ALTER TABLE reservations ADD COLUMN reservationName TEXT');
          } catch (_) {}
        }
      },
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Mahmoud Abou Salem: Customers Table
    await db.execute('''
      CREATE TABLE customers(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        email TEXT,
        phone TEXT,
        address TEXT
      )
    ''');

    // Michael Muliro: Airplanes Table
    await db.execute('''
      CREATE TABLE airplanes(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        model TEXT,
        capacity INTEGER,
        airline TEXT,
        registrationNumber TEXT
      )
    ''');

    // Avin Malik: Reservations Table
    await db.execute('''
      CREATE TABLE reservations(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        reservationName TEXT,
        customerName TEXT,
        flightNumber TEXT,
        seatNumber TEXT,
        bookingDate TEXT
      )
    ''');

    // Nissen Sandigu: Flights Table
    await db.execute('''
      CREATE TABLE flights(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        flightNumber TEXT,
        origin TEXT,
        destination TEXT,
        departureTime TEXT,
        status TEXT
      )
    ''');
  }

  // --- Generic CRUD helpers ---
  Future<int> insert(String table, Map<String, dynamic> row) async {
    Database db = await database;
    return await db.insert(table, row);
  }

  Future<List<Map<String, dynamic>>> queryAllRows(String table) async {
    Database db = await database;
    return await db.query(table);
  }

  Future<int> update(String table, String idColumn, Map<String, dynamic> row) async {
    Database db = await database;
    int id = row['id'];
    return await db.update(table, row, where: '$idColumn = ?', whereArgs: [id]);
  }

    Future<int> delete(String table, String idColumn, int id) async {
    Database db = await database;
    return await db.delete(table, where: '$idColumn = ?', whereArgs: [id]);
  }
}
