import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  // ======================================
  // GET DATABASE
  // ======================================
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDB('sipilah.db');

    return _database!;
  }

  // ======================================
  // INIT DATABASE
  // ======================================
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();

    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 2, onCreate: _createDB);
  }

  // ======================================
  // CREATE TABLE
  // ======================================
  Future<void> _createDB(Database db, int version) async {
    // ============================
    // TABEL RIWAYAT SCAN
    // ============================
    await db.execute('''
      CREATE TABLE riwayat_scan (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        image TEXT,
        nama TEXT,
        confidence TEXT,
        tanggal TEXT
      )
    ''');
  }

  // ======================================
  // INSERT SCAN
  // ======================================
  Future<int> insertScan(Map<String, dynamic> data) async {
    final db = await instance.database;

    return await db.insert('riwayat_scan', data);
  }

  // ======================================
  // GET ALL SCAN
  // ======================================
  Future<List<Map<String, dynamic>>> getAllScan() async {
    final db = await instance.database;

    return await db.query('riwayat_scan', orderBy: 'id DESC');
  }

  // ======================================
  // DELETE SCAN
  // ======================================
  Future<int> deleteScan(int id) async {
    final db = await instance.database;

    return await db.delete('riwayat_scan', where: 'id = ?', whereArgs: [id]);
  }
}