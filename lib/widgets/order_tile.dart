import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/bread.dart';

class OrderTile extends StatelessWidget {
  final Order order;
  final List<Bread> breads;
  const OrderTile(this.order, this.breads, {super.key});

  @override
  Widget build(BuildContext context) {
    final bread = breads.firstWhere((b) => b.id == order.breadId, orElse: () => Bread(name: 'Tidak diketahui', price: 0));
    return Card(
      child: ListTile(
        title: Text('${order.customerName} - ${bread.name}'),
        subtitle: Text('Lokasi: ${order.latitude ?? '-'}, ${order.longitude ?? '-'}'),
      ),
    );
  }
}
