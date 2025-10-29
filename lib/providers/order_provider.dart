import 'package:flutter/foundation.dart';
import '../db/db_helper.dart';
import '../models/order.dart';
import '../models/bread.dart';

class OrderProvider with ChangeNotifier {
  final DBHelper _dbHelper = DBHelper.instance;
  List<Bread> breads = [];
  List<Order> orders = [];

  Future<void> loadData() async {
    breads = await _dbHelper.getBreads();
    orders = await _dbHelper.getOrders();
    notifyListeners();
  }

  Future<void> addOrder(Order order) async {
    await _dbHelper.insertOrder(order); // ✅ kirim object, bukan Map
    await loadData();
  }

  /// 🧾 Cetak semua data pesanan dari database ke console (debug)
  Future<void> debugPrintOrders() async {
    final db = await _dbHelper.database;
    final result = await db.query('orders');

    if (result.isEmpty) {
      debugPrint("📭 Belum ada data pesanan di database.");
    } else {
      debugPrint("===== 📋 DAFTAR PESANAN DI DATABASE =====");
      for (var row in result) {
        debugPrint(row.toString());
      }
      debugPrint("========================================");
    }
  }
}
