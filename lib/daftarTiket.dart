import 'package:flutter/material.dart';
import 'pembayaran.dart'; 

class TicketListScreen extends StatelessWidget {
  const TicketListScreen({super.key});

  final List<Map<String, String>> availableTickets = const [
    {
      'name': 'Argo Parahyangan',
      'class': 'Eksekutif',
      'price': 'Rp 250.000',
      'time': '08:00 - 11:15',
    },
    {
      'name': 'Serayu Pagi',
      'class': 'Ekonomi',
      'price': 'Rp 120.000',
      'time': '07:30 - 17:00',
    },
    {
      'name': 'Gajayana',
      'class': 'Eksekutif',
      'price': 'Rp 450.000',
      'time': '18:00 - 05:00',
    },
  ];


  Widget _buildTicketCard(
      BuildContext context, Map<String, String> ticket) {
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
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Kelas: ${ticket['class']}!'),
                Text(
                  ticket['time']!,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.green),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  ticket['price']!,
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const PaymentScreen()),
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tiket Tersedia (GMR - BD)'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: availableTickets.length,
        itemBuilder: (context, index) {
          final ticket = availableTickets[index];
          return _buildTicketCard(context, ticket);
        },
      ),
    );
  }
}