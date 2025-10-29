import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'providers/order_provider.dart';
import 'screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Inisialisasi provider dan load data dari database
  final orderProvider = OrderProvider();
  await orderProvider.loadData();

  runApp(RotiKuApp(orderProvider: orderProvider));
}

class RotiKuApp extends StatelessWidget {
  final OrderProvider orderProvider;
  const RotiKuApp({super.key, required this.orderProvider});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: orderProvider,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.brown,
          textTheme: GoogleFonts.poppinsTextTheme(),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
