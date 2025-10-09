// lib/pages/my_tickets_page.dart

import 'package:flutter/material.dart';
import 'ticket_service.dart';
import 'ticket_card.dart';

class MyTicketsPage extends StatelessWidget {
  const MyTicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Getter ini sekarang sudah pintar dan hanya mengembalikan tiket aktif
    final tickets = TicketService.instance.activeTickets;

    if (tickets.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long, size: 80, color: Colors.grey.shade300),
            SizedBox(height: 16),
            Text(
              'Belum Ada Tiket Aktif',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              'Tiket untuk perjalanan mendatang akan muncul di sini.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: tickets.length,
      itemBuilder: (context, index) {
        return TicketCard(ticket: tickets[index]);
      },
    );
  }
}
