import 'dart:io';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  // =========================
  // INIT DATABASE
  // =========================
  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('Mahasiswa.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    print("DB PATH: $path");

    return await openDatabase(
      path,
      version: 2, // 🔥 versi dinaikkan
      onCreate: _createDB,
      onUpgrade: (db, oldVersion, newVersion) async {
        await db.execute("DROP TABLE IF EXISTS mahasiswa");
        await db.execute("DROP TABLE IF EXISTS schedules");
        await db.execute("DROP TABLE IF EXISTS news");
        await _createDB(db, newVersion);
      },
    );
  }

  // =========================
  // CREATE TABLE (FINAL)
  // =========================
  Future<void> _createDB(Database db, int version) async {
    print("DATABASE DIBUAT");

    await db.execute('''
      CREATE TABLE mahasiswa(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT,
        nim TEXT,
        password TEXT, -- ✅ tambahan
        kelas TEXT,
        prodi TEXT,
        angkatan INTEGER,
        foto TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE schedules (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        hari TEXT,
        jam TEXT,
        mata_kuliah TEXT,
        dosen TEXT,
        ruangan TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE news (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        content TEXT,
        date TEXT
      )
    ''');

    // =========================
    // DEFAULT USER
    // =========================
    await db.insert('mahasiswa', {
      'nama': 'Azriel Al Khafidz',
      'nim': '10824007',
      'password': '123456',
      'kelas': 'TK-24',
      'prodi': 'Teknik Komputer',
      'angkatan': 2024,
      'foto': '',
    });

    // =========================
    // DEFAULT SCHEDULE
    // =========================
    await db.insert('schedules', {
      'hari': 'Senin',
      'jam': '08:00 - 10:00',
      'mata_kuliah': 'Pemrograman Mobile',
      'dosen': 'Bapak Andi',
      'ruangan': 'Lab A',
    });

    // =========================
    // DEFAULT NEWS
    // =========================
    await db.insert('news', {
      'title': 'Seminar Nasional',
      'content': 'Pendaftaran seminar nasional resmi dibuka.',
      'date': '2026-04-22',
    });
  }

  // =========================
  // LOGIN (NIM + PASSWORD)
  // =========================
  Future<Map<String, dynamic>?> login(String nim, String password) async {
    final db = await database;

    final result = await db.query(
      'mahasiswa',
      where: 'nim = ? AND password = ?',
      whereArgs: [nim, password],
    );

    if (result.isNotEmpty) {
      print("LOGIN BERHASIL");
      return result.first;
    }

    print("LOGIN GAGAL");
    return null;
  }

  // =========================
  // REGISTER
  // =========================
  Future<int> registerUser(Map<String, dynamic> user) async {
    final db = await database;
    return await db.insert('mahasiswa', user);
  }

  Future<int> updateUser(Map<String, dynamic> user, String nim) async {
  final db = await database;

  return await db.update(
      'mahasiswa',
      user,
      where: 'nim = ?',
      whereArgs: [nim],
    );
  }

  // =========================
  // GET DATA
  // =========================
  Future<List<Map<String, dynamic>>> getUsers() async {
    final db = await database;
    return await db.query('mahasiswa');
  }

  Future<List<Map<String, dynamic>>> getSchedules() async {
    final db = await database;
    return await db.query('schedules');
  }

  Future<List<Map<String, dynamic>>> getNews() async {
    final db = await database;
    return await db.query('news');
  }
}