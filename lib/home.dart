// lib/home.dart

import 'package:flutter/material.dart';
import 'daftarStasiun.dart';
import 'daftarTiket.dart';
import 'package:intl/intl.dart';

// IMPORT HALAMAN-HALAMAN BARU
import 'my_tickets_page.dart';
import 'history_page.dart';
import 'profile_page.dart'; // <-- IMPORT HALAMAN PROFIL

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  String? _stasiunAsal;
  String? _stasiunTujuan;
  DateTime? _tanggalPergi;

  Widget _buildSearchPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'Pesan Tiket',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          _buildStationInput(
            context,
            'Stasiun Keberangkatan',
            _stasiunAsal,
            () => _navigateToStationSelection(context, 'Asal'),
          ),
          const SizedBox(height: 15),
          _buildStationInput(
            context,
            'Stasiun Tujuan',
            _stasiunTujuan,
            () => _navigateToStationSelection(context, 'Tujuan'),
          ),
          const SizedBox(height: 15),
          InkWell(
            onTap: () => _pilihTanggal(context),
            child: InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Tanggal Pergi',
                border: OutlineInputBorder(),
                prefixIcon: Icon(
                  Icons.calendar_today,
                  color: Colors.blueAccent,
                ),
              ),
              child: Text(
                _tanggalPergi == null
                    ? 'Pilih Tanggal'
                    : DateFormat(
                        'dd MMMM yyyy',
                        'id_ID',
                      ).format(_tanggalPergi!),
                style: TextStyle(
                  fontSize: 16,
                  color: _tanggalPergi != null
                      ? Colors.black
                      : Colors.grey.shade600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              if (_stasiunAsal != null &&
                  _stasiunTujuan != null &&
                  _tanggalPergi != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TicketListScreen(
                      stasiunAsal: _stasiunAsal!,
                      stasiunTujuan: _stasiunTujuan!,
                      tanggal: _tanggalPergi!,
                    ),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Harap lengkapi semua data pencarian!'),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
              backgroundColor: Colors.deepOrange,
              foregroundColor: Colors.white,
            ),
            child: const Text(
              'CARI TIKET KERETA',
              style: TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pilihTanggal(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _tanggalPergi ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _tanggalPergi) {
      setState(() {
        _tanggalPergi = picked;
      });
    }
  }

  void _navigateToStationSelection(BuildContext context, String type) async {
    final selectedStation = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StationListScreen(selectionType: type),
      ),
    );
    if (selectedStation != null) {
      setState(() {
        if (type == 'Asal') {
          _stasiunAsal = selectedStation;
        } else {
          _stasiunTujuan = selectedStation;
        }
      });
    }
  }

  Widget _buildStationInput(
    BuildContext context,
    String label,
    String? selectedValue,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          prefixIcon: Icon(
            Icons.location_on_outlined,
            color: Colors.blueAccent,
          ),
        ),
        child: Text(
          selectedValue ?? 'Pilih Stasiun',
          style: TextStyle(
            fontSize: 16,
            color: selectedValue != null ? Colors.black : Colors.grey.shade600,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // --- GANTI PLACEHOLDER PROFIL DENGAN HALAMAN YANG ASLI ---
    final List<Widget> _pages = [
      _buildSearchPage(),
      const MyTicketsPage(),
      const HistoryPage(),
      const ProfilePage(), // <-- DI SINI PERUBAHANNYA
    ];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'KERETA KENCANA 🚂',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
        automaticallyImplyLeading: false,
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Tiket Saya',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Riwayat'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
