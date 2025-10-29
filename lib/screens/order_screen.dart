import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/order_provider.dart';
import '../models/order.dart';
import '../models/bread.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _latController = TextEditingController();
  final TextEditingController _longController = TextEditingController();
  Bread? _selectedBread;
  String _statusText = "Belum mengambil lokasi";

  Future<void> _getLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    setState(() {
      _statusText = "Memeriksa izin lokasi...";
    });

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        _statusText = "Layanan lokasi tidak aktif ❌";
      });
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          _statusText = "Izin lokasi ditolak ❌";
        });
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        _statusText = "Izin lokasi ditolak permanen 🚫";
      });
      return;
    }

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _latController.text = position.latitude.toStringAsFixed(6);
      _longController.text = position.longitude.toStringAsFixed(6);
      _statusText = "Lokasi berhasil diambil ✅";
    });
  }

  Future<void> _saveOrder() async {
    if (_nameController.text.isEmpty ||
        _selectedBread == null ||
        _latController.text.isEmpty ||
        _longController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Lengkapi semua data sebelum menyimpan ❗"),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    final newOrder = Order(
      customerName: _nameController.text,
      breadId: _selectedBread!.id!,
      latitude: double.tryParse(_latController.text),
      longitude: double.tryParse(_longController.text),
    );

    final provider = Provider.of<OrderProvider>(context, listen: false);
    await provider.addOrder(newOrder);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Pesanan berhasil disimpan ✅"),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<OrderProvider>(context);
    final breads = provider.breads;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Buat Pesanan",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.brown.shade300,
      ),
      backgroundColor: const Color(0xFFFDF7F2),
      body: provider.breads.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // === INFORMASI PELANGGAN ===
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Informasi Pelanggan",
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.brown.shade700)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: "Nama Pelanggan",
                        prefixIcon: Icon(Icons.person_outline),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<Bread>(
                      value: _selectedBread,
                      decoration: const InputDecoration(
                        labelText: "Pilih Roti",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.bakery_dining_outlined),
                      ),
                      items: breads.map((bread) {
                        return DropdownMenuItem<Bread>(
                          value: bread,
                          child: Text(bread.name),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedBread = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // === LOKASI GPS ===
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Lokasi GPS",
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.brown.shade700)),
                    const SizedBox(height: 8),
                    ElevatedButton.icon(
                      onPressed: _getLocation,
                      icon: const Icon(Icons.my_location),
                      label: Text(
                        "Ambil Lokasi Sekarang",
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.brown.shade400,
                        foregroundColor: Colors.white,
                        padding:
                        const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _latController,
                      readOnly: true,
                      decoration: const InputDecoration(
                        labelText: "Latitude",
                        prefixIcon: Icon(Icons.explore_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _longController,
                      readOnly: true,
                      decoration: const InputDecoration(
                        labelText: "Longitude",
                        prefixIcon: Icon(Icons.explore),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _statusText,
                      style: GoogleFonts.poppins(
                          fontSize: 13, color: Colors.grey[700]),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // === TOMBOL SIMPAN ===
            ElevatedButton.icon(
              onPressed: _saveOrder,
              icon: const Icon(Icons.save_rounded),
              label: Text(
                "Simpan Pesanan",
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600, fontSize: 16),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown.shade400,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
