import 'package:flutter/material.dart';
import 'login.dart';
// 1. IMPORT BARU UNTUK INISIALISASI LOKALISASI
import 'package:intl/date_symbol_data_local.dart';

// 2. UBAH main() MENJADI ASYNC UNTUK MENUNGGU INISIALISASI
Future<void> main() async {
  // 3. TAMBAHKAN DUA BARIS PENTING DI BAWAH INI
  // Memastikan semua widget Flutter sudah siap sebelum menjalankan kode lain
  WidgetsFlutterBinding.ensureInitialized();
  // Memuat data lokalisasi untuk Bahasa Indonesia ('id_ID')
  await initializeDateFormatting('id_ID', null);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KERETA KENCANA',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: LoginScreen(),
    );
  }
}
