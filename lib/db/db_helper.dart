import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/bread.dart';
import '../models/order.dart';

class DBHelper {
  static final DBHelper instance = DBHelper._init();
  static Database? _database;

  DBHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('rotiku.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE breads(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        price INTEGER NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE orders(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        customerName TEXT NOT NULL,
        breadId INTEGER NOT NULL,
        latitude REAL,
        longitude REAL,
        FOREIGN KEY (breadId) REFERENCES breads (id)
      )
    ''');

    // ✅ Tambahkan data awal roti (seed data)
    await db.insert('breads', {'name': 'Roti Coklat', 'price': 5000});
    await db.insert('breads', {'name': 'Roti Keju', 'price': 7000});
    await db.insert('breads', {'name': 'Roti Sosis', 'price': 8000});
    await db.insert('breads', {'name': 'Roti Tawar', 'price': 4000});
  }

  // === Fungsi untuk mengambil semua roti ===
  Future<List<Bread>> getBreads() async {
    final db = await instance.database;
    final result = await db.query('breads', orderBy: 'id ASC');
    return result.map((e) => Bread.fromMap(e)).toList();
  }

  // === Fungsi untuk mengambil semua pesanan ===
  Future<List<Order>> getOrders() async {
    final db = await instance.database;
    final result = await db.query('orders', orderBy: 'id DESC');
    return result.map((e) => Order.fromMap(e)).toList();
  }

  // === Fungsi untuk menambahkan pesanan ===
  Future<void> insertOrder(Order order) async {
    final db = await instance.database;
    await db.insert(
      'orders',
      order.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace, // ✅ hindari duplikat id
    );
  }

  // === Hapus pesanan berdasarkan ID ===
  Future<void> deleteOrder(int id) async {
    final db = await instance.database;
    await db.delete('orders', where: 'id = ?', whereArgs: [id]);
  }

  // === Tambahan opsional: hapus semua pesanan ===
  Future<void> clearOrders() async {
    final db = await instance.database;
    await db.delete('orders');
  }
}
