import 'package:flutter/material.dart';
import '../models/bread.dart';

class BreadCard extends StatelessWidget {
  final Bread bread;
  const BreadCard(this.bread, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8F3),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.shade100.withOpacity(0.5),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            _getBreadImage(bread.name),
            width: 55,
            height: 55,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(
          bread.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.brown,
          ),
        ),
        subtitle: Text(
          'Harga: Rp${bread.price}',
          style: TextStyle(
            color: Colors.brown.shade400,
            fontSize: 14,
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.brown),
      ),
    );
  }

  /// Fungsi untuk menyesuaikan gambar berdasarkan nama roti
  String _getBreadImage(String name) {
    if (name.toLowerCase().contains('coklat')) {
      return 'assets/images/roti_coklat.jpg';
    } else if (name.toLowerCase().contains('keju')) {
      return 'assets/images/roti_keju.jpg';
    } else if (name.toLowerCase().contains('sobek')) {
      return 'assets/images/roti_sobek.jpg';
    } else {
      return 'assets/images/roti_default.jpg';
    }
  }
}
