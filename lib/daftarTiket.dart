// daftarTiket.dart (PERUBAHAN)
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'pembayaran.dart';

class TicketListScreen extends StatelessWidget {
  // PERUBAHAN 1: Terima data dari HomeScreen
  final String stasiunAsal;
  final String stasiunTujuan;
  final DateTime tanggal;

  const TicketListScreen({
    super.key,
    required this.stasiunAsal,
    required this.stasiunTujuan,
    required this.tanggal,
  });

  // Data tiket dummy
  final List<Map<String, String>> availableTickets = const [
    // ... data tiket tetap sama
    {
      'name': 'Argo Parahyangan',
      'class': 'Eksekutif',
      'price': '250000',
      'time': '08:00 - 11:15',
    },
    {
      'name': 'Serayu Pagi',
      'class': 'Ekonomi',
      'price': '120000',
      'time': '07:30 - 17:00',
    },
    {
      'name': 'Gajayana',
      'class': 'Eksekutif',
      'price': '450000',
      'time': '18:00 - 05:00',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Format harga agar lebih mudah dibaca
    final currencyFormatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    // Mengambil singkatan stasiun dari string, misal "Stasiun Gambir (GMR)" -> "GMR"
    final asalShort = stasiunAsal.substring(
      stasiunAsal.indexOf('(') + 1,
      stasiunAsal.indexOf(')'),
    );
    final tujuanShort = stasiunTujuan.substring(
      stasiunTujuan.indexOf('(') + 1,
      stasiunTujuan.indexOf(')'),
    );

    return Scaffold(
      appBar: AppBar(
        // PERUBAHAN 2: Judul dinamis sesuai pencarian
        title: Text(
          'Tiket ($asalShort - $tujuanShort)',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: availableTickets.length,
        itemBuilder: (context, index) {
          final ticket = availableTickets[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 15),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ticket['name']!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Kelas: ${ticket['class']!}'),
                      Text(
                        ticket['time']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        currencyFormatter.format(
                          double.parse(ticket['price']!),
                        ),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          // PERUBAHAN 3: Kirim data tiket yang dipilih ke halaman pembayaran
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PaymentScreen(
                                ticketData: ticket,
                                stasiunAsal: stasiunAsal,
                                stasiunTujuan: stasiunTujuan,
                                tanggal: tanggal,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('PILIH'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
