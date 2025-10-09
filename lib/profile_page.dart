import 'package:flutter/material.dart';
import '../login.dart'; // Import halaman login untuk navigasi saat logout

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // Fungsi untuk menampilkan dialog konfirmasi logout
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Konfirmasi Logout'),
          content: Text('Apakah Anda yakin ingin keluar dari akun Anda?'),
          actions: <Widget>[
            TextButton(
              child: Text('Batal'),
              onPressed: () {
                Navigator.of(context).pop(); // Tutup dialog
              },
            ),
            TextButton(
              child: Text('Keluar', style: TextStyle(color: Colors.red)),
              onPressed: () {
                // Logika untuk logout
                // Navigasi ke halaman Login dan hapus semua halaman sebelumnya
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                  (Route<dynamic> route) => false,
                );
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Kita tidak perlu AppBar di sini karena sudah ada di HomeScreen
      backgroundColor: Colors.grey[200],
      body: ListView(
        children: [
          // --- BAGIAN HEADER PROFIL ---
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.blueAccent,
                  child: Icon(Icons.person, size: 60, color: Colors.white),
                ),
                SizedBox(height: 16),
                Text(
                  'Pengguna Kencana', // Data dummy
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  'pengguna.kencana@email.com', // Data dummy
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),

          // --- BAGIAN MENU ---
          _buildMenuSection(context),
        ],
      ),
    );
  }

  // Widget terpisah untuk bagian menu agar lebih rapi
  Widget _buildMenuSection(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          _buildMenuTile(
            icon: Icons.person_outline,
            title: 'Edit Profil',
            onTap: () {
              // Tambahkan fungsionalitas nanti
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Fitur "Edit Profil" belum tersedia.')),
              );
            },
          ),
          _buildMenuTile(
            icon: Icons.settings_outlined,
            title: 'Pengaturan',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Fitur "Pengaturan" belum tersedia.')),
              );
            },
          ),
          _buildMenuTile(
            icon: Icons.help_outline,
            title: 'Pusat Bantuan',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Fitur "Pusat Bantuan" belum tersedia.'),
                ),
              );
            },
          ),
          // --- MENU LOGOUT (KHUSUS) ---
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text('Keluar', style: TextStyle(color: Colors.red)),
            onTap: () {
              // Panggil dialog konfirmasi saat menu logout di-klik
              _showLogoutDialog(context);
            },
          ),
        ],
      ),
    );
  }

  // Template untuk setiap baris menu agar tidak duplikat kode
  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey[800]),
      title: Text(title),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
