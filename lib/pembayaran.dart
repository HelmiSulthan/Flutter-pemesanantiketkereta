// lib/pembayaran.dart (KODE LENGKAP)

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'konfirmasi_pembayaran.dart';
// IMPORT BARU UNTUK MENGAKSES MODEL DAN SERVICE
import 'ticket_service.dart';
import 'ticket_model.dart';

class PaymentScreen extends StatefulWidget {
  final Map<String, String> ticketData;
  final String stasiunAsal;
  final String stasiunTujuan;
  final DateTime tanggal;

  const PaymentScreen({
    super.key,
    required this.ticketData,
    required this.stasiunAsal,
    required this.stasiunTujuan,
    required this.tanggal,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? _selectedPaymentMethod;
  final List<String> _paymentMethods = [
    'Kartu Kredit/Debit',
    'Transfer Bank',
    'E-Wallet',
  ];
  final List<IconData> _paymentIcons = [
    Icons.credit_card,
    Icons.wallet,
    Icons.phone_android,
  ];

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    final price = double.parse(widget.ticketData['price']!);
    final ticketName = widget.ticketData['name']!;
    final ticketClass = widget.ticketData['class']!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pembayaran', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueAccent,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.blue.shade50,
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ringkasan Pembelian',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Text('$ticketName ($ticketClass)')),
                    Text(currencyFormatter.format(price)),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Bayar',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      currencyFormatter.format(price),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrange,
                        fontSize: 22,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Pilih Metode Pembayaran',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _paymentMethods.length,
              itemBuilder: (context, index) {
                final method = _paymentMethods[index];
                return RadioListTile<String>(
                  title: Text(method),
                  value: method,
                  groupValue: _selectedPaymentMethod,
                  onChanged: (String? value) {
                    setState(() {
                      _selectedPaymentMethod = value;
                    });
                  },
                  secondary: Icon(
                    _paymentIcons[index],
                    color: Colors.blueAccent,
                  ),
                  activeColor: Colors.blueAccent,
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                if (_selectedPaymentMethod != null) {
                  // --- LOGIKA UTAMA ADA DI SINI ---
                  // 1. Pisahkan string waktu berangkat dan tiba
                  final timeParts = widget.ticketData['time']!.split(' - ');

                  // 2. Buat objek tiket dari data yang ada
                  final newTicket = TicketModel(
                    trainName: widget.ticketData['name']!,
                    trainClass: widget.ticketData['class']!,
                    price: double.parse(widget.ticketData['price']!),
                    departureStation: widget.stasiunAsal,
                    arrivalStation: widget.stasiunTujuan,
                    departureDate: widget.tanggal,
                    departureTime: timeParts[0]
                        .trim(), // .trim() untuk hapus spasi
                    arrivalTime: timeParts[1].trim(),
                  );

                  // 3. Simpan tiket ke service pusat kita
                  TicketService.instance.addTicket(newTicket);

                  // 4. Lanjutkan navigasi ke halaman konfirmasi
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ConfirmationScreen(),
                    ),
                    (Route<dynamic> route) => false,
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Harap pilih metode pembayaran dahulu!'),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'BAYAR SEKARANG',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
