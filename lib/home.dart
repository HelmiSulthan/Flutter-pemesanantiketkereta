import 'package:flutter/material.dart';
import 'daftarStasiun.dart'; 
import 'daftarTiket.dart'; 

// 1. Convert to StatefulWidget
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 2. State to manage the selected tab index (optional, but good practice)
  int _selectedIndex = 0; 

  // 3. The main content of the home screen will be the first 'tab'
  // For a full BottomNavBar, you'd typically have a list of screens here.
  // For this update, we keep the main content in the body.
  
  Widget _buildStationInput(
      BuildContext context, String label, String hint, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: const OutlineInputBorder(),
          prefixIcon: Icon(Icons.location_on_outlined, color: Colors.blueAccent),
        ),
        child: Text(
          hint, 
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }


  void _navigateToStationSelection(BuildContext context, String type) async {
    final selectedStation = await Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => StationListScreen(selectionType: type)),
    );
    
    if (selectedStation != null) {
      // Handle selected station update here in a StatefulWidget
    }
  }

  // The quick menu items are no longer needed as a separate Row/Column in the body
  // The _buildQuickMenuItem function is also removed as BottomNavigationBarItem handles the display.

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pesan Tiket Kereta 🚂', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueAccent,
        actions: const [
          IconButton(
            icon: Icon(Icons.person, color: Colors.white),
            onPressed: null,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Cari Tiket',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            
            _buildStationInput(
              context,
              'Stasiun Keberangkatan',
              'Stasiun Gambir (GMR)',
              () => _navigateToStationSelection(context, 'Asal'),
            ),
            const SizedBox(height: 15),

            _buildStationInput(
              context,
              'Stasiun Tujuan',
              'Stasiun Bandung (BD)',
              () => _navigateToStationSelection(context, 'Tujuan'),
            ),
            const SizedBox(height: 15),

            // Date Input - Ideally this would also be a tappable widget to open a date picker
            const InputDecorator(
              decoration: InputDecoration(
                labelText: 'Tanggal Pergi',
                hintText: 'Pilih Tanggal',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.calendar_today, color: Colors.blueAccent),
              ),
              child: Text('25 November 2025', style: TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 30),

            // Search Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TicketListScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.deepOrange, 
                foregroundColor: Colors.white,
              ),
              child: const Text('CARI TIKET KERETA', style: TextStyle(fontSize: 18)),
            ),

            // 4. 'Menu Cepat' section is REMOVED from the body
          ],
        ),
      ),
      
      // 5. Add BottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda', // Changed for the Home/Search screen
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Tiket Saya',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Riwayat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_activity),
            label: 'Promo',
          ),
        ],
        currentIndex: _selectedIndex, // Connect to the state variable
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed, // Important for more than 3 items
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
          // In a real app, you would navigate to the corresponding screen here
          // For example: if (index == 1) Navigator.push(context, MaterialPageRoute(...))
        },
      ),
    );
  }
}
