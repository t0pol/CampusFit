import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static const String _databaseName = 'aktivitas_fisik.db';
  static const int _databaseVersion = 1;

  static const String tableUsers = 'users';
  static const String tableAktivitas = 'aktivitas_fisik';
  static const String tableSensorLogs = 'sensor_logs';
  static const String tableNotifikasi = 'notifikasi';
  static const String tablePreferences = 'user_preferences';

  Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableUsers (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        npm TEXT NOT NULL UNIQUE,
        beratBadan REAL NOT NULL,
        usia INTEGER NOT NULL,
        gender TEXT NOT NULL,
        createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
        updatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
      )
    ''');

    await db.execute('''
      CREATE TABLE $tableAktivitas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        tanggal DATE NOT NULL,
        langkah INTEGER NOT NULL DEFAULT 0,
        jarakTempuh REAL NOT NULL DEFAULT 0.0,
        kalori REAL NOT NULL DEFAULT 0.0,
        durasiAktivitas INTEGER NOT NULL DEFAULT 0,
        akselerasi REAL DEFAULT 0.0,
        createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
        updatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (userId) REFERENCES $tableUsers(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE INDEX idx_aktivitas_userId_tanggal 
      ON $tableAktivitas(userId, tanggal)
    ''');

    await db.execute('''
      CREATE TABLE $tableSensorLogs (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        tipeData TEXT NOT NULL,
        nilaiX REAL DEFAULT NULL,
        nilaiY REAL DEFAULT NULL,
        nilaiZ REAL DEFAULT NULL,
        magnitude REAL DEFAULT NULL,
        langkah INTEGER DEFAULT NULL,
        timestamp DATETIME NOT NULL,
        FOREIGN KEY (userId) REFERENCES $tableUsers(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE INDEX idx_sensor_logs_userId_timestamp 
      ON $tableSensorLogs(userId, timestamp)
    ''');

    await db.execute('''
      CREATE TABLE $tableNotifikasi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        tipe TEXT NOT NULL,
        judul TEXT NOT NULL,
        pesan TEXT NOT NULL,
        terbaca BOOLEAN DEFAULT 0,
        createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (userId) REFERENCES $tableUsers(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE INDEX idx_notifikasi_userId 
      ON $tableNotifikasi(userId)
    ''');

    await db.execute('''
      CREATE TABLE $tablePreferences (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL UNIQUE,
        targetLangkah INTEGER DEFAULT 10000,
        intervalReminder INTEGER DEFAULT 30,
        aktifkanNotifikasi BOOLEAN DEFAULT 1,
        tema TEXT DEFAULT 'light',
        updatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (userId) REFERENCES $tableUsers(id) ON DELETE CASCADE
      )
    ''');
  }

  // Users operations
  Future<int> insertUser(Map<String, dynamic> row) async {
    final db = await database;
    return await db.insert(tableUsers, row);
  }

  Future<Map<String, dynamic>?> getUserByNpm(String npm) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      tableUsers,
      where: 'npm = ?',
      whereArgs: [npm],
    );
    if (maps.isNotEmpty) {
      return maps.first;
    }
    return null;
  }

  Future<Map<String, dynamic>?> getUserById(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      tableUsers,
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return maps.first;
    }
    return null;
  }

  Future<int> updateUser(int id, Map<String, dynamic> row) async {
    final db = await database;
    return await db.update(
      tableUsers,
      row,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Aktivitas operations
  Future<int> insertAktivitas(Map<String, dynamic> row) async {
    final db = await database;
    return await db.insert(tableAktivitas, row);
  }

  Future<int> updateAktivitas(int id, Map<String, dynamic> row) async {
    final db = await database;
    return await db.update(
      tableAktivitas,
      row,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<Map<String, dynamic>?> getAktivitasHariIni(int userId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      tableAktivitas,
      where: 'userId = ? AND tanggal = DATE("now")',
      whereArgs: [userId],
    );
    if (maps.isNotEmpty) {
      return maps.first;
    }
    return null;
  }

  Future<List<Map<String, dynamic>>> getAktivitasByDateRange(
    int userId,
    DateTime start,
    DateTime end,
  ) async {
    final db = await database;
    return await db.query(
      tableAktivitas,
      where: 'userId = ? AND tanggal BETWEEN ? AND ?',
      whereArgs: [
        userId,
        start.toString().split(' ')[0],
        end.toString().split(' ')[0],
      ],
      orderBy: 'tanggal DESC',
    );
  }

  // Preferences operations
  Future<void> insertOrUpdatePreferences(
    int userId,
    Map<String, dynamic> preferences,
  ) async {
    final db = await database;
    final existing = await db.query(
      tablePreferences,
      where: 'userId = ?',
      whereArgs: [userId],
    );

    if (existing.isNotEmpty) {
      await db.update(
        tablePreferences,
        {...preferences, 'updatedAt': DateTime.now().toString()},
        where: 'userId = ?',
        whereArgs: [userId],
      );
    } else {
      await db.insert(tablePreferences, {
        ...preferences,
        'userId': userId,
        'updatedAt': DateTime.now().toString(),
      });
    }
  }

  Future<Map<String, dynamic>?> getPreferences(int userId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      tablePreferences,
      where: 'userId = ?',
      whereArgs: [userId],
    );
    if (maps.isNotEmpty) {
      return maps.first;
    }
    return null;
  }

  // Sensor logs operations
  Future<void> insertSensorLog(Map<String, dynamic> log) async {
    final db = await database;
    await db.insert(tableSensorLogs, log);
  }

  // Notifikasi operations
  Future<void> insertNotifikasi(Map<String, dynamic> notif) async {
    final db = await database;
    await db.insert(tableNotifikasi, notif);
  }

  // Utility functions
  Future<void> resetDatabaseHariIni(int userId) async {
    final db = await database;
    await db.update(
      tableAktivitas,
      {
        'langkah': 0,
        'jarakTempuh': 0.0,
        'kalori': 0.0,
        'durasiAktivitas': 0,
        'akselerasi': 0.0,
        'updatedAt': DateTime.now().toString(),
      },
      where: 'userId = ? AND tanggal = DATE("now")',
      whereArgs: [userId],
    );
  }

  Future<void> cleanOldSensorLogs() async {
    final db = await database;
    await db.delete(
      tableSensorLogs,
      where: 'timestamp < datetime("now", "-90 days")',
    );
  }
}
