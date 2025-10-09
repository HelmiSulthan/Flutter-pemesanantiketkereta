// lib/services/ticket_service.dart

import 'ticket_model.dart';

class TicketService {
  TicketService._privateConstructor();
  static final TicketService instance = TicketService._privateConstructor();

  // Hanya ada SATU sumber data utama untuk semua tiket yang dibeli
  final List<TicketModel> _allPurchasedTickets = [];

  // --- GETTER PINTAR DIMULAI DI SINI ---

  // 1. Getter untuk TIKET AKTIF
  //    Menyaring daftar utama dan hanya mengembalikan tiket yang tanggalnya belum lewat
  List<TicketModel> get activeTickets {
    final now = DateTime.now();
    return _allPurchasedTickets
        .where((ticket) => ticket.fullDepartureDateTime.isAfter(now))
        .toList();
  }

  // 2. Getter untuk RIWAYAT
  //    Mengembalikan semua tiket, diurutkan dari yang terbaru
  List<TicketModel> get ticketHistory {
    // Kita urutkan agar tiket terbaru muncul di paling atas
    _allPurchasedTickets.sort(
      (a, b) => b.fullDepartureDateTime.compareTo(a.fullDepartureDateTime),
    );
    return _allPurchasedTickets;
  }

  // Fungsi untuk menambah tiket baru tetap sama
  void addTicket(TicketModel ticket) {
    _allPurchasedTickets.add(ticket);
  }
}
