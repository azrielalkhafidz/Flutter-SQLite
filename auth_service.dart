import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user_model.dart';

class AuthService {
  static const String _sessionTokenKey = 'scholary_session_token';
  static const String _currentUserKey = 'scholary_current_user';

  static Database? _database;

  // ================= DATABASE =================
  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'Mahasiswa.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE mahasiswa(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nama TEXT NOT NULL,
          nim TEXT UNIQUE NOT NULL,
          kelas TEXT,
          prodi TEXT,
          angkatan INTEGER,
          foto TEXT,
          password TEXT NOT NULL
        )
        ''');

        // Data awal
        await db.insert('mahasiswa', {
          'nama': 'Azriel Al Khafidz',
          'nim': '10824007',
          'kelas': 'TI-4A',
          'prodi': 'Informatika',
          'angkatan': 2022,
          'foto': '',
          'password': '123321',
        });
      },
    );
  }

  // ================= REGISTER =================
  static Future<String?> register({
    required String fullName,
    required String nim,
    required String password,
  }) async {
    try {
      final db = await database;

      final check = await db.query(
        'mahasiswa',
        where: 'nim = ?',
        whereArgs: [nim],
      );

      if (check.isNotEmpty) {
        return 'NIM sudah terdaftar';
      }

      await db.insert('mahasiswa', {
        'nama': fullName,
        'nim': nim,
        'kelas': 'TI-4A',
        'prodi': 'Informatika',
        'angkatan': 2022,
        'foto': '',
        'password': password,
      });

      return null;
    } catch (e) {
      return 'Terjadi kesalahan: $e';
    }
  }

  // ================= LOGIN =================
  static Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    try {
      final db = await database;

      final result = await db.query(
        'mahasiswa',
        where: 'nim = ? AND password = ?',
        whereArgs: [username, password],
      );

      if (result.isNotEmpty) {
        final data = result.first;

        final user = UserModel(
          nama: data['nama'].toString(),
          nim: data['nim'].toString(),
          password: data['password'].toString(),
          kelas: data['kelas'].toString(),
          prodi: data['prodi'].toString(),
          angkatan: data['angkatan'].toString(),
          foto: data['foto']?.toString(),
        );

        return {
          'success': true,
          'user': user,
        };
      }

      return {
        'success': false,
        'message': 'NIM atau Password salah',
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Terjadi kesalahan: $e',
      };
    }
  }

  // ================= SESSION =================
  static Future<void> saveSession(
    String token,
    UserModel user,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_sessionTokenKey, token);
    await prefs.setString(
      _currentUserKey,
      jsonEncode(user.toMap()),
    );
  }

  static Future<Map<String, dynamic>?> getSession() async {
    final prefs = await SharedPreferences.getInstance();

    final token = prefs.getString(_sessionTokenKey);
    final userJson = prefs.getString(_currentUserKey);

    if (token != null && userJson != null) {
      final userMap = jsonDecode(userJson) as Map<String, dynamic>;

      return {
        'token': token,
        'user': UserModel.fromMap(userMap),
      };
    }

    return null;
  }

  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_sessionTokenKey);
    await prefs.remove(_currentUserKey);
  }

  // ================= UPDATE PROFILE =================
  static Future<void> updateProfile(UserModel user) async {
    final db = await database;

    await db.update(
      'mahasiswa',
      {
        'nama': user.nama,
        'nim': user.nim,
        'password': user.password,
        'kelas': user.kelas,
        'prodi': user.prodi,
        'angkatan': user.angkatan,
        'foto': user.foto,
      },
      where: 'nim = ?',
      whereArgs: [user.nim],
    );

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      _currentUserKey,
      jsonEncode(user.toMap()),
    );
  }
}
